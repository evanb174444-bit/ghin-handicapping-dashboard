## Monthly Trials export — December 2, 2026

### Two-stage monthly intake — December 2 decision

**Stage 1: DBeaver queries** — 01, 03, 04, 05, 06, 07, 08, 09; supplementary 10 Offseason. No routine 02. **Stage 2: manual reports/external sources** — Evan obtains Paid Media workbook (Gupta optional cross-check) and the appropriate HubSpot affiliate report. NGF and GA4 are also Stage 2 external sources; retrieve them directly where access permits instead of requesting unnecessary manual exports. Use latest available periods, preserving normal NGF lag and missing-report status. See the current monthly runbook for detailed checklist and scope. Neither stage authorizes publication.

**Closeout / next run:** [Current monthly runbook](../../docs/MONTHLY_REFRESH_CURRENT.md) supersedes older preparation-only status, filenames and full-history language below. Routine03/04 only completed month;06 monthly events plus refreshed cohorts/pools; no02. Original sources and historical notes remain preserved.

Routine 06 exports only the newly completed month for trial created/start/signup events, same-day candidate destinations, timing and diagnostics. For this refresh: >= 2026-11-01 and < 2026-12-01. Dataset names monthly_trial_destinations and monthly_trial_destination_associations deliberately replace the old YTD/cumulative names. Adapt the bundle importer; this is not a drop-in cumulative replacement. Replace the month partition instead of appending duplicate monthly records.

Refresh the compact creation-cohort aggregates for all creation months before cutoff, with outcomes/maturity observed at extraction; replace previous cohort rows, never add old and new cohort totals. This captures late conversions for earlier trials without re-exporting historical monthly activity. Current trial pools are a fresh snapshot. Do not sum per-month distinct golfers or timing shares into lifetime figures. Preserve saved cumulative historical records and their source dates where an exact deduplicated cumulative refresh is unavailable; request a targeted reconciliation only for a demonstrated gap. Signup/candidate matching is not proof of paid conversion. SQL preparation is not database validation or completed importer adaptation.

Run the updated 06_trials.sql; output trials_monthly_refresh_2026-12-02.csv. Preserve the earlier SQL in local reports.

## Monthly scores: incremental exports — December 2, 2026

Routine score exports 03 (totals/posting mix) and 04 (demographics) must cover only the newly completed calendar month. For this refresh use >= 2026-11-01 AND < 2026-12-01. Do not rerun historical years each month. Preserve saved history and replace/upsert the complete returned month, never append duplicate aggregates. Recompute YTD and comparisons locally from retained months. Request targeted older periods only for an identified gap, correction or reconciliation, explaining why. Current attribution/demographics reflect extraction state; do not silently reclassify stored history.

05 Score participation remains January 1 through execution for its current eligible population, including zero scores. Membership snapshots and product bundles retain their own contracts. Already delivered 03 full-history CSV remains preserved; use its November rows and do not ask Evan to rerun 03. The next 04 export is November only. Prior-year November comparisons use retained data, with a targeted backfill only if that month is missing.

## Current monthly export instruction — December 1, 2026

Evan directs minimizing routine queries. Derive new-to-GHIN acquisition locally from export 01 (all-status national membership detail); do not request export 02 acquisition history as a routine monthly export. This supersedes older instructions retaining 02 because an importer expected it. Adapt the importer instead of asking Evan for redundant data.

Routine order: **01, 03, 04, 05, 06, 07, 08, 09** — seven national core queries plus the separate GC snapshot, **eight operational queries total**. Keep existing numbers for stable file references. Next after memberships is **03 Scores: totals and posting mix**. GA4, marketing and other external sources remain separate.

Acquisition uses membership-view `golfer_creation_date`, distinct golfer IDs after selected scope/type/access filters, all membership statuses, and the approved GC club list. Never substitute membership creation or golfer-record created_at. Preserve approved 2020 adjustments, zero GC acquisition in 2020–2021, original overall totals and historical exceptions. Validate the local derivation against retained history, explain drift, and do not overwrite history blindly. Current affiliations do not prove historical acquisition channel. This instruction does not claim an automated importer or completed rebuild.

Retain 02 SQL and prior exports as diagnostic references, not a monthly requirement. Only request a targeted supplemental export if validation identifies a specific field or coverage gap that 01 cannot resolve; explain the gap first.

# December 1 refresh — local preparation

Completed activity: January–November 2026, compared with the same 2025 period. Exclusive cutoff: 2026-12-01. Snapshots reflect actual execution, not reconstructed November 30 states. Preserve historical adjustments and current-source affiliation definitions.

Run 01, 03–09 sequentially in DBeaver Production BigData. Scores mix and demographics remain separate. Run the entire statement and export all rows as UTF-8 CSV with headers, comma delimiter, double quotes, empty NULL, numeric formatting off and no JSON truncation. Do not apply Active-only filters. Preserve session timezone and record the actual export start/end, connection and row count. Save CSVs in Downloads.

First export: 01_memberships.sql → memberships_2026-12-01.csv.

Other exports: 03 scores_posting_mix; 04 scores_demographics; 05 score_participation; 06 trials_full_refresh; 07 gps; 08 challenges; 09 gc_current_snapshot. Each filename ends _2026-12-01.csv. If run later, record actual execution date and use that date in the filename.

01–05 and 09 derive from the November 3 pack; 06–08 derive from the later November 13 pack. SQL hashes and lineage are in sql_sha256.json. Dates advanced without changing population rules. Prepared only: execution and export validation remain required. Acquisition uses golfer_creation_date, not club-join dates; retain all membership statuses nationally and GC-specific Archived exclusions in 09.

Separate sources: GA4 Sentry/app and getahandicap web analytics require November data and separately deduplicated Jan–November active users. Marketing/affiliate reports and NGF November rounds must come from their own sources; retain existing dates until supplied. Historical billing/retention exceptions remain subject to their approved runbooks.

No dashboard data changed and no publication performed. Validate returned files, archive private raw sources, adapt dated importers, reconcile totals, and review locally before publication.
