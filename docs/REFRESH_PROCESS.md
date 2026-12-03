# Dashboard refresh process

### Two-stage monthly intake — December 2 decision

**Stage 1: DBeaver queries** — 01, 03, 04, 05, 06, 07, 08, 09; supplementary 10 Offseason. No routine 02. **Stage 2: manual reports/external sources** — Evan obtains Paid Media workbook (Gupta optional cross-check) and the appropriate HubSpot affiliate report. NGF and GA4 are also Stage 2 external sources; retrieve them directly where access permits instead of requesting unnecessary manual exports. Use latest available periods, preserving normal NGF lag and missing-report status. See the current monthly runbook for detailed checklist and scope. Neither stage authorizes publication.

**Current through December 2, 2026:** Start with [the current monthly refresh runbook](MONTHLY_REFRESH_CURRENT.md). It supersedes older period/status statements below. November is installed locally, Paid Media/NGF through October; Affiliate attribution remains unresolved pending HubSpot. No publication. Preserve dated evidence below.

## 1. Set the run contract

Read [metric definitions](METRIC_DEFINITIONS.md), [installed source coverage](OPERATIONS_HANDOFF.md#installed-section-coverage-and-baseline-checks) and the relevant [numerical provenance](DATA_PROVENANCE.md). Record the requested sections, extraction date, completed-month cutoff, prior-year windows and source timezone before changing data. A monthly refresh does not authorize publication.

Check ignored LOCAL_ENVIRONMENT.md for private source and legacy workspace locations. Processing portability is incomplete: [PORTABILITY_INVENTORY.json](PORTABILITY_INVENTORY.json) identifies 35 scripts with machine-specific paths and GC entrypoints not yet migrated. Do not run a dated command unchanged or assume all listed tools exist in this root. No unattended all-section runner exists.

## 2. Obtain operational extracts

Evan runs read-only SQL in DBeaver. Confirm the Production BigData server/connection mapping; the database name alone is not confirmation. The shared dataset contracts are:

| Export | Contract and most recent prepared SQL |
|---|---|
| 01 Memberships | All-status membership detail; `sql/refresh_2026-11-03/01_memberships.sql` |
| 02 Acquisition | Retain aggregate history contract where its importer requires it; `sql/refresh_2026-11-03/02_acquisition_history.sql` |
| 03 Score totals/mix | Separate heavy extract; `sql/refresh_2026-11-03/03_scores_posting_mix.sql` |
| 04 Score demographics | Separate heavy extract; `sql/refresh_2026-11-03/04_scores_demographics.sql` |
| 05 Participation | Active trial/non-trial pools including zero scores; `sql/refresh_2026-11-03/05_score_participation.sql` |
| 06 Trials | `sql/refresh_2026-11-13/06_trials.sql` |
| 07 GPS | `sql/refresh_2026-11-13/07_gps.sql` |
| 08 Challenges | `sql/refresh_2026-11-13/08_challenges.sql` |
| 09 GC snapshot | Supplementary rich GC source; `sql/refresh_2026-11-03/09_gc_snapshot.sql` (preserved dated contract) |

SQL filenames identify preserved contract versions, not reusable current-date commands. Check the actual files exist and adapt date bounds and manifests for the requested run before execution. National 01 cannot replace rich GC 09 without validated population/field equivalence. January–October national acquisition was successfully derived from the November 3 membership detail; a new acquisition export is not mandatory when an approved membership-derived path is validated for the requested section. Do not request redundant extracts merely to reach a fixed file count.

Monthly charts exclude partial current months. Current pools, tenure, score participation and observed cohort outcomes retain their specific execution-time definitions. The session timezone must remain recorded. Run heavy exports sequentially. If resource limits require split periods, use nonoverlapping documented boundaries without changing eligibility predicates, adding LIMIT or dropping dimensions.

Export UTF-8 CSV with headers, comma delimiter, double quotes, empty NULLs, number formatting off, no truncation and all rows. DBeaver Query the database exports execute again; the actual export captures are authoritative. Log connection, timezone, start/end timestamps, row count, file size and SHA-256. Do not resave large source files through Excel.

## 3. Archive and validate

Copy original deliveries unchanged to new dated private storage. Never overwrite past snapshots. Preserve all capture timestamps and batches; do not claim one frozen transaction. Keep raw IDs, names, DOB, credentials, private matching tables and staging databases out of this repo and the hosted artifact.

Validate schema, required fields, keys, duplicate joins, status/scope filters, date coverage and missing values. Current affiliation/age cannot reconstruct historical affiliation/age. Bundle manifest rows are metadata; preserve original row_data and extraction definitions. Missing sections are unavailable, never zero. A failed or partial export cannot replace an installed dataset.

`python3 scripts/unpack_dashboard_bundles.py --output <new-private-output-directory> <trials.csv> <gps.csv> <challenges.csv>` checks envelope structure. Replace all placeholders. A SUCCESS file and unpack_manifest.json mean unpacking succeeded, not that metric calculations are certified. Review original manifests as well; the helper may not carry all definitions forward.

Archive GC membership-level expiration, golfer/club/membership keys, statuses, creation/status dates, Index flags and capture metadata with every delivery. Match saved prior expirations for the same golfer and club. If expiration data is missing, identify the source gap while the current delivery is retrievable; do not invent historical dates or silently reuse an older snapshot.

## 4. Calculate and install

Choose the section's existing importer and inspect its source paths, output paths, cutoff parameters and fixed expected totals before execution. Adapt into a new private staging run; never write into another authoring folder by accident. The legacy GC updater/recovery/NH tools remain outside this checkout until ported; use the GC runbook for their calculation sequence and do not assume a root command exists.

Apply established definitions, exclusions and approved historical corrections. Use disk-backed/bounded-memory processing for large membership data. Publish anonymous aggregates only. Preserve earlier validated history when adding new months. Reconcile every split/partition and quantify source-overlap drift; never scale one source to match another.

Synchronize processed JSON, source metadata, native rendering helpers and embedded HTML where required. The lifecycle iframe reads its own `gc-dashboard-summary/lifecycle/data/` copies; national processed data alone does not update those files. The old lifecycle builder targets the legacy authoring workspace and overwrites renderer/layout content: port and verify it before reuse.

## 5. Reconcile before review

- Membership keys are unique after joins; selected-scope membership rows and distinct people reconcile independently. Preserve unresolved scope and missing joins in the audit.
- Acquisition has expected months and correct population/date definitions; preserve 2020 corrections and pre-launch GC zeros.
- Monthly scores reconcile separately by source and selected scope. Posting mix and demographics describe the same scores and must not be added together. Document independent-read differences without manufactured balancing rows.
- Participation is unique by population/golfer; all five score bands partition each pool. Unmatched golfers keep actual counts. Pools are not additive unique people.
- Trial event/destination/creation-cohort partitions reconcile at their own grain. GPS date, renewal-status, tenure and missing-date groups reconcile to their defined pool. Challenge joins retain exactly one counter row per challenge and approved scope.
- GC latest-month recovery agrees in Membership and Recovery views. NH eligibility and Index classification use the correct historical file. Estimates and unclassified records remain identified.
- Compare against an existing same-period baseline for parity. A newly completed month differing from the prior month is a CHANGE, not automatically a failure.

Write an aggregate audit with source hashes, capture ranges, applied definitions, reconciliation totals, warnings, retained sections and changed files. No raw identities in the audit.

## 6. Review and release

Follow [REVIEW_AND_PUBLISH.md](REVIEW_AND_PUBLISH.md). Retain prior truthful section coverage if Marketing or another source is pending. Report what changed and what remains unavailable. Only Evan's explicit destination-specific authorization permits a push. After an authorized deployment, verify the actual authenticated page rather than treating a successful push as proof.
