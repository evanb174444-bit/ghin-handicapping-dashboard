-- READ ONLY. Export all rows as trial_conversion_timing_monthly_2024-06_through_2026-11.csv
-- Uses the existing chart's unit: retained trial SOURCE CONVERSION RECORDS.
-- NOT distinct golfers, verified paid memberships, or trial-creation cohorts.
-- Month = signup/conversion month; elapsed days = calendar-date difference
-- from actual trial_start_date. Do not alter the database session timezone.
-- Historical backfill is a fresh observation; reconcile revisions before installing.
WITH months AS (
    SELECT generate_series(DATE '2024-06-01', DATE '2026-11-01',
                           INTERVAL '1 month')::date AS conversion_month
), bands(bucket_order, bucket_label, lower_days, upper_days) AS (
    VALUES (1, 'First day', 0, 0),
           (2, 'Next day', 1, 1),
           (3, 'First week', 2, 7),
           (4, 'First month', 8, 30),
           (5, 'Beyond 1 month', 31, NULL::integer)
), source_rows AS (
    SELECT golfer_id, sign_up_date, trial_start_date,
           date_trunc('month', sign_up_date)::date AS conversion_month,
           CASE
               WHEN trial_start_date IS NULL THEN 'Missing trial-start date'
               WHEN NOT isfinite(trial_start_date) THEN 'Non-finite trial-start date'
               WHEN sign_up_date::date < trial_start_date::date
                   THEN 'Conversion before trial start'
               ELSE 'Valid'
           END AS timing_status,
           CASE WHEN isfinite(trial_start_date)
                THEN sign_up_date::date - trial_start_date::date END AS elapsed_days
    FROM public.trial_golfers
    WHERE sign_up_date >= TIMESTAMP '2024-06-01'
      AND sign_up_date < TIMESTAMP '2026-12-01'
), month_totals AS (
    SELECT conversion_month,
           COUNT(*) AS raw_conversion_records,
           COUNT(*) FILTER (WHERE timing_status = 'Valid') AS valid_timing_records,
           COUNT(*) FILTER (WHERE timing_status <> 'Valid') AS timing_exception_records,
           COUNT(*) FILTER (WHERE golfer_id IS NULL) AS missing_golfer_id_records,
           COUNT(DISTINCT golfer_id) AS unique_golfers,
           COUNT(*) FILTER (WHERE golfer_id IS NOT NULL)
             - COUNT(DISTINCT (golfer_id, sign_up_date::date))
                 FILTER (WHERE golfer_id IS NOT NULL) AS repeated_golfer_day_records
    FROM source_rows GROUP BY conversion_month
), bucket_counts AS (
    SELECT conversion_month,
           CASE WHEN elapsed_days = 0 THEN 1
                WHEN elapsed_days = 1 THEN 2
                WHEN elapsed_days <= 7 THEN 3
                WHEN elapsed_days <= 30 THEN 4 ELSE 5 END AS bucket_order,
           COUNT(*) AS conversion_records,
           COUNT(DISTINCT golfer_id) AS unique_golfers
    FROM source_rows WHERE timing_status = 'Valid'
    GROUP BY conversion_month, bucket_order
), output AS (
    SELECT 'timing_bucket'::text AS record_type, m.conversion_month,
           b.bucket_order, b.bucket_label, b.lower_days, b.upper_days,
           COALESCE(c.conversion_records, 0) AS conversion_records,
           COALESCE(c.unique_golfers, 0) AS unique_golfers,
           COALESCE(c.conversion_records, 0)::numeric
              / NULLIF(t.valid_timing_records, 0) AS share_of_valid_conversions,
           COALESCE(t.raw_conversion_records, 0) AS monthly_raw_conversion_records,
           COALESCE(t.valid_timing_records, 0) AS monthly_valid_timing_records,
           COALESCE(t.timing_exception_records, 0) AS monthly_timing_exception_records,
           COALESCE(t.missing_golfer_id_records, 0) AS monthly_missing_golfer_id_records,
           COALESCE(t.repeated_golfer_day_records, 0) AS monthly_repeated_golfer_day_records
    FROM months m CROSS JOIN bands b
    LEFT JOIN bucket_counts c USING (conversion_month, bucket_order)
    LEFT JOIN month_totals t USING (conversion_month)
    UNION ALL
    SELECT 'month_summary', m.conversion_month, 0, 'All source conversions',
           NULL::integer, NULL::integer,
           COALESCE(t.raw_conversion_records, 0), COALESCE(t.unique_golfers, 0),
           NULL::numeric,
           COALESCE(t.raw_conversion_records, 0), COALESCE(t.valid_timing_records, 0),
           COALESCE(t.timing_exception_records, 0), COALESCE(t.missing_golfer_id_records, 0),
           COALESCE(t.repeated_golfer_day_records, 0)
    FROM months m LEFT JOIN month_totals t USING (conversion_month)
    UNION ALL
    SELECT 'timing_exception', s.conversion_month, 99, s.timing_status,
           NULL::integer, NULL::integer, COUNT(*), COUNT(DISTINCT s.golfer_id),
           NULL::numeric,
           t.raw_conversion_records, t.valid_timing_records,
           t.timing_exception_records, t.missing_golfer_id_records,
           t.repeated_golfer_day_records
    FROM source_rows s JOIN month_totals t USING (conversion_month)
    WHERE s.timing_status <> 'Valid'
    GROUP BY s.conversion_month, s.timing_status, t.raw_conversion_records,
             t.valid_timing_records, t.timing_exception_records,
             t.missing_golfer_id_records, t.repeated_golfer_day_records
)
SELECT statement_timestamp() AS extracted_at, current_database() AS source_database,
       current_setting('TimeZone') AS reporting_timezone, o.*,
       DATE '2024-06-01' AS period_start,
       DATE '2026-12-01' AS period_end_exclusive
FROM output o ORDER BY conversion_month, bucket_order, record_type, bucket_label;
-- Expected minimum: 150 bucket rows + 30 monthly summaries.
-- Nonzero timing exceptions add rows. Shares use only valid timing rows.
-- Repeated golfer/day is diagnostic, not proof of duplicate source records;
-- no silent deduplication changes the established chart's counting unit.
-- NULL/infinite signup dates cannot belong to a finite conversion month and
-- are outside this bounded monthly report. Invalid start dates remain exceptions.
