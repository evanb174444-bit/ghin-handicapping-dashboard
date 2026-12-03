## Monthly scores: incremental exports — December 2, 2026

**Current through December 2, 2026:** Start with [the current monthly refresh runbook](MONTHLY_REFRESH_CURRENT.md). It supersedes older period/status statements below. November is installed locally, Paid Media/NGF through October; Affiliate attribution remains unresolved pending HubSpot. No publication. Preserve dated evidence below.

Routine score exports 03 (totals/posting mix) and 04 (demographics) must cover only the newly completed calendar month. For this refresh use >= 2026-11-01 AND < 2026-12-01. Do not rerun historical years each month. Preserve saved history and replace/upsert the complete returned month, never append duplicate aggregates. Recompute YTD and comparisons locally from retained months. Request targeted older periods only for an identified gap, correction or reconciliation, explaining why. Current attribution/demographics reflect extraction state; do not silently reclassify stored history.

05 Score participation remains January 1 through execution for its current eligible population, including zero scores. Membership snapshots and product bundles retain their own contracts. Already delivered 03 full-history CSV remains preserved; use its November rows and do not ask Evan to rerun 03. The next 04 export is November only. Prior-year November comparisons use retained data, with a targeted backfill only if that month is missing.

# Score posting process and definitions

Use [the refresh process](REFRESH_PROCESS.md) and [metric definitions](METRIC_DEFINITIONS.md). Exact source totals, independent export differences and five-band reconciliation are preserved in [DATA_PROVENANCE.md](DATA_PROVENANCE.md). Offseason rules are in [OFFSEASON_SCORES.md](OFFSEASON_SCORES.md).

## Posting totals and composition

Count eligible score rows by created_at; exclude deleted and penalty records, retain UnderReview/Temporary and other accepted types. Current primary-club/member-type attribution is not historical affiliation. Regular and Junior flags can overlap; never sum them into All. Posting-method/application/API/holes partitions reconcile within their source, while demographics reconcile to their independent source. Retain real extraction drift and unknown/test/ambiguous buckets; do not force equality through rescaling.

Completed monthly posting and demographics currently end October 31. Preserve earlier history when installing new months. Source hashes, timestamps, selected-population totals and partition audits must accompany each update.

## Participation and Explorer

Eligibility comes from the established active base-table query; attributes match the membership export with its own association definitions. Include zero scores and retain actual bands for unmatched golfers. Trial/non-trial pools may overlap. Trial eligibility does not mean only trial-flagged scores are counted.

Five bands: 0 / 1–7 / 8–24 / 25–49 / 50+. Scores cover January 1 through November 6 execution; attributes use November 3 membership data. Preserve all 383 capture timestamps rather than claiming one snapshot. The current filters use membership attributes, and source-unmatched overall counts stay in reconciliation. Unknown is not fabricated zero activity.

## Rounds comparisons

Use published NGF U.S. rounds-played YoY and the established AGA/Regular GHIN comparison. Only show matched available monthly/YTD periods; NGF currently ends September. Do not infer a count of rounds from score holes, invent NGF totals, or call the two differently scoped measures equivalent.

## Validation

Validate eligible totals and all selected population partitions, demographic dimensions, overlapping/non-overlapping periods, five-band sums, unmatched populations and source timestamps. Inspect labels and date defaults, graph/table switching, legends, grouping and filters in the actual local browser. Dated scripts require source/path/expected-total review; an older passing check does not certify a new delivery.


## December 2 local November scores and Trials installation

November Scores and GHIN Trials — local installation December 2, 2026

03 posting totals already installed: November 4,621,987; January–November 84,579,022. Earlier months retained.
04 demographics: November non-test 4,621,545, 442 below separately captured posting total. No rescaling. All 12 scope/population combinations reconcile internally; January–October demographics retained unchanged.
05 participation: 3,654,850 non-trial golfers; 162,632 trial golfers. Five posting bands retained. Scores January 1 through December 2 execution (382 timestamps), not a completed-November-only snapshot. Membership attributes December 1. Non-trial unmatched 438; trial unmatched 144 remain overall with actual score bands, excluded from matched group filters. Private membership IDs/golfer IDs remain only in raw/SQLite staging; published payloads contain anonymous patterns.
06 national Trials: November 11,243 created, 12,615 activated, 3,748 signup events. Jan–November created169,717; signup85,086, preserving prior national event history. All-event signup count204,415. Earlier event counts/timing records preserved from prior national extraction; November replaces its own partition. Five timing-bin shares recalculated using record counts; monthly distinct golfers are not summed. Fresh 30-month cohort outcomes replace prior outcomes. Current pools active162,571/inactive105,856, overlap2. Candidate destinations do not verify payment.
GC retained history differs slightly from national: GC all-source Jan–November created169,723/signups85,087; each retains its approved independently extracted history. National GC candidate destination count68,518 differs from retained GC series68,826 because earlier candidate matches were extracted separately. November GC candidate count2,988 agrees. No historical overwrites to force reconciliation.
GPS, Challenges, GC data and Offseason source unchanged. No publication.

Processing scripts: output/november_scores_trials/scripts/import_demographics.py; build_participation.py; scripts/import_trials_november_2026.py; scripts/install_november_scores_trials.py.
Validation: scripts/check_november_scores_trials.cjs. Raw manifests and source fingerprints preserved in archived validation reports and processed metadata. Read-only SQL executed by Evan, not agent.
