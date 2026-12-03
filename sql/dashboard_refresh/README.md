## Monthly Trials export — December 2, 2026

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

# SQL reference: dashboard_refresh

This directory preserves query versions and source contracts. Follow [the current refresh process](../../docs/REFRESH_PROCESS.md) for execution, date bounds, export settings and validation. These files are not an automatically advancing monthly runner. Review each query's filters and manifests before reusing it.

For the current shared intake use the November 3 membership/score contracts and November 13 Trials/GPS/Challenges contracts listed in the refresh guide. Do not select an older query merely because it is in this directory.

## Preserved query files

- [01_memberships.sql](01_memberships.sql)
- [02_acquisition_history.sql](02_acquisition_history.sql)
- [03_scores_posting_mix.sql](03_scores_posting_mix.sql)
- [04_scores_demographics.sql](04_scores_demographics.sql)
- [05_score_participation.sql](05_score_participation.sql)
- [06_trials.sql](06_trials.sql)
- [07_gps.sql](07_gps.sql)
- [08_challenges.sql](08_challenges.sql)
