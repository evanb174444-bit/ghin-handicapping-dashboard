-- Fall GHIN campaign measurement intake. One read-only PostgreSQL statement.
-- Export ALL results as ghin_fall_campaign_records_through_2026-11-23.csv.
-- Reporting dates are requested analysis boundaries, not verified campaign launch dates.
-- No names, email, DOB, ZIP, receipt payloads or payment credentials are exported.
-- Private golfer/membership IDs are necessary for deduplication and record matching.
-- This extract does NOT equate membership creation or sign_up_date with verified payment.
-- Current source status is NOT historical status at the reporting cutoff.
WITH
params AS (
    SELECT DATE '2026-11-24' AS cutoff_exclusive
),
trial_history AS (
    SELECT t.id AS trial_record_id, t.golfer_id,
           t.trial_start_date, t.trial_end_date, t.sign_up_date,
           t.created_at AS trial_record_created_at,
           t.updated_at AS trial_record_updated_at,
           t."54_holes_completed" AS holes_54_completed,
           t."54_holes_completed_date" AS holes_54_completed_date
    FROM public.trial_golfers t CROSS JOIN params p
    WHERE t.trial_start_date < p.cutoff_exclusive
       OR t.created_at < p.cutoff_exclusive::timestamp
),
relevant_trial_golfers AS (
    SELECT DISTINCT golfer_id FROM trial_history
    WHERE golfer_id IS NOT NULL AND (
        trial_start_date >= DATE '2025-09-01' AND trial_start_date < DATE '2025-11-24'
        OR trial_start_date >= DATE '2026-09-01' AND trial_start_date < DATE '2026-11-24'
    )
),
membership_source AS (
    SELECT m.id AS golfer_club_id, m.golfer_id, m.club_id,
           m.golf_association_id AS membership_association_id,
           c.golf_association_id AS current_club_association_id,
           c.id AS matched_club_id,
           c.is_test AS club_is_test,
           a.id AS matched_membership_association_id,
           a.name AS membership_association_name,
           a.is_test AS membership_association_is_test,
           a.parent_federation,
           -- Exact creation-date lineage from v_golfer_clubs_common.
           COALESCE(m.create_db2_ts,m.created_at)::date AS membership_creation_date,
           m.create_db2_ts AS legacy_creation_timestamp_raw,
           m.created_at AS record_created_at,
           m.updated_at AS record_updated_at,
           m.status AS membership_status_at_extraction,
           m.status_date AS membership_status_date_raw,
           m.inactive_date AS membership_expiration_date,
           m.inactive_flag AS inactive_flag_raw,
           m.club_rate_id, cr.golf_association_rate_id AS resolved_association_rate_id,
           ar.rate_type AS usga_membership_type,
           ar.amount AS configured_membership_amount_not_payment,
           ar.membership_code AS rate_membership_code,
           ar.membership_description,
           -- Established national USGA-affiliation scope. NULL means unresolved.
           (m.golf_association_id <> 237 AND c.is_test IS FALSE
             AND a.is_test IS FALSE
             AND a.parent_federation='United States Golf Association')
               AS qualifying_national_nontrial_membership
    FROM public.golfer_clubs m
    LEFT JOIN public.clubs c ON c.id=m.club_id
    LEFT JOIN public.golf_associations a ON a.id=m.golf_association_id
    LEFT JOIN public.club_rates cr ON cr.id=m.club_rate_id
    LEFT JOIN public.golf_association_rates ar ON ar.id=cr.golf_association_rate_id
),
-- Earliest retained record is evidence of history, NOT proof of first-ever payment.
retained_nontrial_history AS (
    SELECT golfer_id,
           min(membership_creation_date) FILTER (
               WHERE isfinite(membership_creation_date)) AS earliest_retained_membership_date,
           count(*) AS retained_membership_records,
           count(*) FILTER (WHERE membership_creation_date IS NULL)
               AS retained_memberships_missing_creation_date
    FROM membership_source
    WHERE qualifying_national_nontrial_membership IS TRUE
    GROUP BY golfer_id
),
selected_memberships AS (
    SELECT m.*, h.earliest_retained_membership_date,
           h.retained_membership_records, h.retained_memberships_missing_creation_date
    FROM membership_source m
    LEFT JOIN retained_nontrial_history h ON h.golfer_id=m.golfer_id
    WHERE (
        m.membership_creation_date >= DATE '2025-09-01'
            AND m.membership_creation_date < DATE '2025-11-24'
        OR m.membership_creation_date >= DATE '2026-09-01'
            AND m.membership_creation_date < DATE '2026-11-24'
        OR EXISTS (SELECT 1 FROM relevant_trial_golfers t WHERE t.golfer_id=m.golfer_id)
    )
),
metadata_objects AS (
    SELECT DISTINCT c.oid
    FROM pg_class c JOIN pg_namespace n ON n.oid=c.relnamespace
    LEFT JOIN pg_attribute x ON x.attrelid=c.oid AND x.attnum>0 AND NOT x.attisdropped
    WHERE n.nspname='public' AND c.relkind IN ('r','p','v','m','f')
      AND (
        c.relname IN ('trial_golfers','golfer_clubs','golfers','clubs',
                     'golf_associations','club_rates','golf_association_rates')
        OR c.relname ~* '(payment|purchase|receipt|invoice|checkout|transaction|trial|campaign|attribution)'
        OR x.attname ~* '(^paid|paid_at|payment_id|payment_status|campaign_id|utm_source|utm_campaign|activation_date|activated_at)'
      )
),
source_metadata AS (
    SELECT n.nspname AS schema_name,c.relname AS source_name,
           obj_description(c.oid,'pg_class') AS source_comment,
           CASE WHEN c.relkind IN ('v','m') THEN pg_get_viewdef(c.oid,true) END AS view_definition,
           (SELECT jsonb_agg(jsonb_build_object(
               'column',x.attname,'type',format_type(x.atttypid,x.atttypmod),
               'comment',col_description(c.oid,x.attnum)) ORDER BY x.attnum)
            FROM pg_attribute x WHERE x.attrelid=c.oid AND x.attnum>0 AND NOT x.attisdropped)
              AS columns,
           (SELECT jsonb_agg(jsonb_build_object('name',k.conname,
                     'definition',pg_get_constraintdef(k.oid,true)))
            FROM pg_constraint k WHERE k.conrelid=c.oid) AS constraints
    FROM metadata_objects s JOIN pg_class c ON c.oid=s.oid
    JOIN pg_namespace n ON n.oid=c.relnamespace
),
output AS (
    SELECT 'manifest'::text AS dataset,
      jsonb_build_object(
        'analysis_cutoff_exclusive','2026-11-24',
        'campaign_start','2026-10-01','campaign_end_inclusive','2026-11-23',
        'comparison_start','2025-10-01','comparison_end_inclusive','2025-11-23',
        'baseline_months',jsonb_build_array('2025-09','2026-09'),
        'trial_definition','trial_start_date, not created_at; all retained earlier trials included for dedup/history checks',
        'paid_definition','Unverified: membership records and configured rates do not prove payment',
        'membership_scope','USGA-affiliated non-test membership association, non-test club, not trial association 237; unresolved records retained for audit',
        'history_limit','Current retained records; no assertion of complete deleted/merged history or historical eligibility',
        'observation_limit','End-date and latest statuses observed at extraction; preserve recorded future signups and apply cutoff in analysis',
        'timezone_limit','Session timezone recorded; timestamp-without-time-zone source convention requires confirmation',
        'campaign_launch','Requested reporting boundary only; not independently verified'
      ) AS row_data
    UNION ALL SELECT 'trial_history',to_jsonb(t) FROM trial_history t
    UNION ALL SELECT 'membership_candidates',to_jsonb(m) FROM selected_memberships m
    UNION ALL SELECT 'source_metadata',to_jsonb(s) FROM source_metadata s
    UNION ALL SELECT 'validation',jsonb_build_object(
       'trial_rows',(SELECT count(*) FROM trial_history),
       'distinct_trial_record_ids',(SELECT count(DISTINCT trial_record_id) FROM trial_history),
       'trial_rows_missing_golfer_id',(SELECT count(*) FROM trial_history WHERE golfer_id IS NULL),
       'trial_rows_missing_start',(SELECT count(*) FROM trial_history WHERE trial_start_date IS NULL),
       'trial_rows_nonfinite_start',(SELECT count(*) FROM trial_history WHERE NOT isfinite(trial_start_date)),
       'duplicate_golfer_start_groups',(SELECT count(*) FROM (
          SELECT golfer_id,trial_start_date FROM trial_history WHERE golfer_id IS NOT NULL
          GROUP BY golfer_id,trial_start_date HAVING count(*)>1) d),
       'selected_membership_rows',(SELECT count(*) FROM selected_memberships),
       'distinct_selected_membership_ids',(SELECT count(DISTINCT golfer_club_id) FROM selected_memberships),
       'membership_rows_missing_golfer_id',(SELECT count(*) FROM selected_memberships WHERE golfer_id IS NULL),
       'membership_rows_unresolved_scope',(SELECT count(*) FROM selected_memberships WHERE qualifying_national_nontrial_membership IS NULL),
       'retained_trial_first_date',(SELECT min(trial_start_date) FROM trial_history WHERE isfinite(trial_start_date)),
       'retained_trial_last_date',(SELECT max(trial_start_date) FROM trial_history WHERE isfinite(trial_start_date))
    )
)
SELECT dataset, statement_timestamp() AS extracted_at,
       current_database() AS source_database,
       current_setting('TimeZone') AS reporting_timezone,
       row_data
FROM output;
