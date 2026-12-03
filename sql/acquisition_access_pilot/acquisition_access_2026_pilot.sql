-- One read-only PostgreSQL query. 2026 January-October pilot only.
-- Export ALL rows as acquisition_access_2026_jan_oct_pilot.csv.
-- Same acquisition date and population rules as the existing acquisition chart.
-- All statuses exposed by v_golfer_clubs are included; no Active-only filter.
-- Current club affiliations/access are NOT original joining channel/access.
-- Fresh extraction may differ from the installed November 3 snapshot.
WITH gc_scope(club_id) AS (
    VALUES
    (54806),(54807),(54808),(54809),(54810),(54811),(54812),(54813),
    (54814),(54815),(54816),(54817),(54818),(54819),(54820),(54821),
    (54822),(54823),(54824),(54825),(54827),(54828),(54830),(54831),
    (54832),(54833),(54834),(54835),(54836),(54837),(54838),(54839),
    (54840),(54841),(54842),(54843),(54844),(54845),(54846),(54847),
    (54849),(54850),(54851),(54852),(54853),(54854),(54855),(54856),
    (54857),(54858),(54859),(54860),(54861),(54862),(54863),(54864),
    (54865)
), qualifying AS (
    SELECT m.golfer_club_id, m.golfer_id,
           date_trunc('month',m.golfer_creation_date)::date AS reporting_month,
           CASE WHEN a.parent_federation='United States Golf Association'
                THEN 'AGA' ELSE 'International' END AS association_scope,
           CASE WHEN m.usga_membership_type='Standard' THEN 'Regular'
                WHEN m.usga_membership_type='Junior' THEN 'Junior'
                ELSE 'Unclassified' END AS member_population,
           c.club_category, c.club_type,
           gc.club_id IS NOT NULL AS is_gc,
           -- Matches review_membership_exports.classify precedence exactly.
           CASE WHEN gc.club_id IS NOT NULL THEN 'Public'
                WHEN c.club_category IN ('Affiliate','WORE')
                     OR c.club_type IN ('Type 2','Type 3') THEN 'Public'
                WHEN c.club_category='Private' THEN 'Private'
                WHEN c.club_category IN ('Public','Semi-Private','Resort','Municipal','Military')
                     THEN 'Public'
                ELSE 'Unknown' END AS access_type
    FROM public.v_golfer_clubs m
    JOIN public.v_clubs c ON c.club_id=m.club_id
    JOIN public.v_associations a ON a.association_id=m.association_id
    LEFT JOIN gc_scope gc ON gc.club_id=m.club_id
    WHERE c.is_test='No' AND a.is_test='No'
      AND nullif(btrim(a.parent_federation),'') IS NOT NULL
      AND m.association_id<>237
      AND m.golfer_creation_date>=DATE '2026-01-01'
      AND m.golfer_creation_date<DATE '2026-11-01'
), selected_golfers AS (
    -- Deduplicate AFTER each selected membership-level filter.
    SELECT q.reporting_month,s.scope,p.population,x.access,q.golfer_id,
           bool_or(q.is_gc) AS has_gc,
           bool_or(q.access_type='Public') AS has_public,
           bool_or(q.access_type='Private') AS has_private,
           bool_or(q.access_type='Unknown') AS has_unknown
    FROM qualifying q
    CROSS JOIN LATERAL (VALUES (q.association_scope),('All Associations')) s(scope)
    CROSS JOIN LATERAL (VALUES (q.member_population),('All Members')) p(population)
    CROSS JOIN LATERAL (VALUES (q.access_type),('All Access Types')) x(access)
    WHERE q.golfer_id IS NOT NULL
    GROUP BY q.reporting_month,s.scope,p.population,x.access,q.golfer_id
), grouped AS (
    SELECT reporting_month,scope,population,access,
           count(*) AS new_golfers,
           count(*) FILTER(WHERE has_gc) AS new_gc_golfers,
           count(*) FILTER(WHERE NOT has_gc) AS new_golfers_excluding_gc,
           count(*) FILTER(WHERE has_public AND has_private) AS public_private_overlap,
           count(*) FILTER(WHERE has_public AND has_unknown) AS public_unknown_overlap,
           count(*) FILTER(WHERE has_private AND has_unknown) AS private_unknown_overlap,
           count(*) FILTER(WHERE has_public AND has_private AND has_unknown) AS three_way_access_overlap
    FROM selected_golfers
    GROUP BY reporting_month,scope,population,access
), grid AS (
    SELECT d::date AS reporting_month,s.scope,p.population,x.access
    FROM generate_series(DATE '2026-01-01',DATE '2026-10-01',INTERVAL '1 month') d
    CROSS JOIN (VALUES ('All Associations'),('AGA'),('International')) s(scope)
    CROSS JOIN (VALUES ('All Members'),('Regular'),('Junior'),('Unclassified')) p(population)
    CROSS JOIN (VALUES ('All Access Types'),('Public'),('Private'),('Unknown')) x(access)
), monthly AS (
    SELECT g.*,coalesce(a.new_golfers,0) AS new_golfers,
           coalesce(a.new_gc_golfers,0) AS new_gc_golfers,
           coalesce(a.new_golfers_excluding_gc,0) AS new_golfers_excluding_gc,
           coalesce(a.public_private_overlap,0) AS public_private_overlap,
           coalesce(a.public_unknown_overlap,0) AS public_unknown_overlap,
           coalesce(a.private_unknown_overlap,0) AS private_unknown_overlap,
           coalesce(a.three_way_access_overlap,0) AS three_way_access_overlap
    FROM grid g LEFT JOIN grouped a USING(reporting_month,scope,population,access)
), classification_audit AS (
    SELECT club_category,club_type,access_type,is_gc,
           count(*) AS qualifying_view_rows,
           count(DISTINCT golfer_id) AS distinct_golfers
    FROM qualifying GROUP BY club_category,club_type,access_type,is_gc
), output AS (
    SELECT 'manifest'::text AS dataset,
           jsonb_build_object(
             'period_start','2026-01-01','period_end_exclusive','2026-11-01',
             'creation_field','v_golfer_clubs.golfer_creation_date',
             'counting_unit','Distinct golfer_id after selected membership filters',
             'access_definition','Existing classify precedence: GC Public; Affiliate/WORE or Type 2/3 Public; Private Private; Public/Semi-Private/Resort/Municipal/Military Public; other Unknown',
             'affiliation','Current at extraction, not verified access at original joining',
             'overlap','Public/Private/Unknown counts can overlap; All Access Types deduplicates them',
             'gc_definition','GC subset among rows passing selected filters; Exclude GC is selected golfers without a selected GC membership',
             'status','No additional status filter; view excludes Archived',
             'scope','Non-test clubs and membership associations; known federation; trial association 237 excluded',
             'baseline','Fresh extraction; compare with installed Nov3 snapshot as drift, not identical visibility',
             'dashboard_change','None: pilot analysis only'
           ) AS row_data
    UNION ALL SELECT 'monthly',to_jsonb(m) FROM monthly m
    UNION ALL SELECT 'classification_audit',to_jsonb(a) FROM classification_audit a
    UNION ALL SELECT 'validation',jsonb_build_object(
       'qualifying_view_rows',(SELECT count(*) FROM qualifying),
       'distinct_membership_ids',(SELECT count(DISTINCT golfer_club_id) FROM qualifying),
       'missing_membership_ids',(SELECT count(*) FROM qualifying WHERE golfer_club_id IS NULL),
       'missing_golfer_ids',(SELECT count(*) FROM qualifying WHERE golfer_id IS NULL),
       'golfers_in_multiple_creation_months',(SELECT count(*) FROM (
          SELECT golfer_id FROM qualifying WHERE golfer_id IS NOT NULL
          GROUP BY golfer_id HAVING count(DISTINCT reporting_month)>1) z),
       'monthly_cells',(SELECT count(*) FROM monthly),
       'all_scope_all_population_ytd',(SELECT sum(new_golfers) FROM monthly
          WHERE scope='All Associations' AND population='All Members' AND access='All Access Types'),
       'private_gc_cells_nonzero',(SELECT count(*) FROM monthly WHERE access='Private' AND new_gc_golfers<>0)
    )
)
SELECT dataset,statement_timestamp() AS extracted_at,
       current_database() AS source_database,current_setting('TimeZone') AS reporting_timezone,
       row_data
FROM output;
