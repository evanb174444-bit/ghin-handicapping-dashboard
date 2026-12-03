# Monthly GC update runbook

**Latest update:** [Current monthly runbook](../MONTHLY_REFRESH_CURRENT.md) records the December 2 local results, authorized June-source November on-time/NH renewals, supplemented453recovery and source periods. Preserve the differing NH and on-time cohort definitions; do not apply old missing-source statements as current status.

Use [the shared refresh process](../REFRESH_PROCESS.md) first. This runbook specifies GC calculations; [metric definitions](../METRIC_DEFINITIONS.md) and [numerical provenance](../DATA_PROVENANCE.md) supply the authoritative population rules and approved exceptions.

## Start the run

When Evan requests the latest GC numbers, locate and validate the intended delivery without requiring manual file renaming or folder setup. Confirm the extraction/snapshot date and the last completed activity month separately. A November snapshot normally supplies October activity; an internal JSON month does not prove the reporting period.

Use read-only database exports as the recurring operational source. Rich GC memberships and expiration/history are still required; the national all-status export is not a certified replacement. Preserve all original exports privately with capture ranges and hashes. See LOCAL_ENVIRONMENT.md for existing archives and legacy calculation code. No complete reusable monthly runner has been migrated into this checkout.

## Required source checks

- Approved 57-club population; exclude Archived memberships and Archived golfer profiles as in the GC snapshot contract. Do not add name-based trial exclusions.
- Membership/golfer/club keys, status, creation/status/expiration dates, DOB/Index flags where required, capture metadata and raw classification lineage.
- Current membership snapshot, actual same-period prior-year snapshot, and the appropriate historical expiration/eligibility snapshot for renewal/NH calculations.
- Saved prior expiration for each same-golfer/same-club recovery candidate. Current renewed expiration is not the prior expiration.
- Current section inputs for Trials, Marketing or other separately sourced modules. Keep pending sections on truthful dates; Marketing currently remains September while October is awaited.

## Calculate in dependency order

1. Validate schemas, membership keys, joins, status partitions, missing dates and source ranges before deriving totals.
2. Apply only the authorized, period-specific source exceptions in provenance. The November reconstructed retention base and June-expiration substitution are not recurring defaults. Preserve raw observed statuses and historical headline series.
3. Derive core membership rows and completed-month acquisition by membership creation. Calculate active-anywhere distinct-golfer rolling retention using the correct prior-year cohort.
4. Derive on-time renewal and NH/indexed renewal using the three-month-prior eligibility file and established observation window. Keep cohort eligible/renewed/not-renewed counts, rates and gap. Preserve NH versus indexed classification from the eligibility source, not the current file.
5. Calculate recovery using the >30 calendar-day rule and same golfer/club prior expiration. Separate within-30 returns, >30 returns and unclassified candidates. Never substitute missing source dates with inferred dates.
6. Reconcile current-month recovery in core membership and Recovery outputs. Reconcile NH cohorts and retention denominator/numerator independently. Keep modelled/partial history and missing classifications explicit.
7. Install approved aggregates into `gc-dashboard-summary/lifecycle/data/`, the related association adapters and parent embedded payloads as applicable. New Member Mix is a separate distinct-joiner calculation, not the core membership-row count.
8. Archive the new expiration snapshot for future eligibility/recovery runs; record original source hashes and actual capture dates. Missing archive fields mean the source package is incomplete even when some display calculations succeeded.

## Legacy processing entrypoints

`update_dashboard_data.py`, `import_combined_gc_snapshot.py`, `update_no_handicap_analysis.py`, `recovery_grace.py`, `archive_expiration_snapshot.py` and the dated reconstruction tool remain in the legacy GC workspace. Inspect each parser, configured paths, inputs and output destinations there before running it. Do not paste old hard-coded monthly commands into this checkout. Port dependencies and certify source/output parity before offering a new automated command.

The old lifecycle preview builder embeds original renderer code and copies aggregate payloads but targets the previous authoring folder. It is not the approved new-root build command. Preserve current layout by migrating the builder and renderer adapters together; do not copy a stale standalone page over the reviewed lifecycle iframe.

## Review

Use [the review/release checklist](../REVIEW_AND_PUBLISH.md). Compare snapshot KPIs with matching prior-year snapshots and completed activity with matching prior-year periods. Rate differences are percentage points. New month differences from the previous live month are expected changes, not parity failures. Validate all GC views and preserve estimates/provenance in data and notes. Push only on explicit authorization for the new changes.
