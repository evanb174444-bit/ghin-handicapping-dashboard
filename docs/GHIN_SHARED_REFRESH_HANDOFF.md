## Monthly Trials export — December 2, 2026

### Two-stage monthly intake — December 2 decision

**Stage 1: DBeaver queries** — 01, 03, 04, 05, 06, 07, 08, 09; supplementary 10 Offseason. No routine 02. **Stage 2: manual reports/external sources** — Evan obtains Paid Media workbook (Gupta optional cross-check) and the appropriate HubSpot affiliate report. NGF and GA4 are also Stage 2 external sources; retrieve them directly where access permits instead of requesting unnecessary manual exports. Use latest available periods, preserving normal NGF lag and missing-report status. See the current monthly runbook for detailed checklist and scope. Neither stage authorizes publication.

**Current through December 2, 2026:** Start with [the current monthly refresh runbook](MONTHLY_REFRESH_CURRENT.md). It supersedes older period/status statements below. November is installed locally, Paid Media/NGF through October; Affiliate attribution remains unresolved pending HubSpot. No publication. Preserve dated evidence below.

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

# Shared national and GC refresh

Use one intake/archiving workflow from [REFRESH_PROCESS.md](REFRESH_PROCESS.md). Share staging only when schemas, populations and periods agree; derive consumer-specific aggregates under [METRIC_DEFINITIONS.md](METRIC_DEFINITIONS.md). Use [DATA_PROVENANCE.md](DATA_PROVENANCE.md) for known source discrepancies and reconstruction exceptions.

National membership rows, national unique golfers, GC active membership rows, distinct New Member Mix joiners, active-anywhere retention and same-club recovery are separate units. Preserve them. One national membership export does not certify rich GC expiration/history coverage. There is no fully migrated unattended combined runner; [PORTABILITY_INVENTORY.json](PORTABILITY_INVENTORY.json) records remaining dependencies.

## December 2 authorization — November recovery using November 2 expiration snapshot

Evan explicitly authorized use of the November 2, 2026 expiration snapshot for November 2026 recovery, with the timing limitation documented in notes; local review only. This is a one-month source exception, not a general relaxation of the start-of-month requirement. Source hash 1c8197c63f1cf0cf5c027ea5941956ee3b45dc49c21aab2427357bd6860210cc. Current outcomes use the December 2 GC snapshot. Same golfer + club and strictly >30 calendar days remain unchanged. November results: 426 longer-lapse recoveries, 490 within-30-day returns, 104 unclassified candidates excluded; 1,020 candidates reconcile. Classified recoveries may undercount early-November returns because the November 2 export may already contain renewed expiration dates; exact effect unknown. No imputation. YTD recoveries 16,465 retain earlier documented estimates. On-time/NH renewal remains separately blocked by the missing September expiration snapshot. Raw source and diagnostics retained in GHIN legacy output/gc_refresh_2026_12_02/ and reports/recovery-november-2026-nov2-override.json. Installed only in the unified local dashboard; no push or change to the old GC production site.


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


## December 2 Advanced GPS November local refresh

Validated export 7: 48 envelope rows, four manifests, 12 November activity/status rows. Archived source SHA256 158094fa5f6c9863c30170340451a62e8eb83b0a2eb994de470fc1edbf30e489 and query preserved privately in legacy data/raw/ghin/2026-12-02/. Replaced the November partition, retained earlier complete activity exactly. YTD new30,810 / renewed68,971; November new2,047 / renewed4,061 / canceled128 / expired163. Current December2 active-flagged103,000 = current-date102,690 + outside-date102 + missing-date208. Auto-renew/tenure summaries replaced with current observations; explicit on/off/unknown categories remain distinct. Activity records are not verified payments or unique subscribers. Lifetime retained-event sum ends November30, with no invented December activity. All non-GPS payloads including refreshed Trials unchanged. Validation: 12 chart modes, partition uniqueness/history preservation, coverage/tenure/auto-renew reconciliation, syntax and local browser review. No publication. Reports and dated processing scripts remain in legacy workspace.


## December 2 — November Sentry Sponsorship local refresh

GA4 GHIN Mobile App property190687937; Nov1–30 report uses100% available data. Events: Permanent_Sentry_Display5,323,596; Sentry_Logo_Display24,687,104; Permanent_Sentry_Click15,382; Sentry_Logo_Click67; session_start13,858,788. Separate whole-property Active users: November2026=2,254,243; Jan1–Nov30 2024=8,744,681 /2025=8,992,834 /2026=9,796,998. These are separately deduplicated periods, never monthly sums. Earlier monthly observations/full2024–2025 annual users retained. Annual2026 users reuse Jan–Nov partial-period count. Event YTD recomputed from January–November monthly records; CTR from total clicks/total impressions, not monthly-rate averages. Earlier observed clicks remain event counts, with December spikes still under investigation. Evidence privately archived legacy data/raw/ga4_app_2026-12-02; SHA fingerprints recorded in ghin_app.json. Updated five tiles (banner/logo impressions, clicks, CTR, active users, sessions), all view/date labels and three-year like-period comparisons. Thirty chart/placement modes and browser totals/selectors verified. Local only; not published.


## December 2 authorized supplemental November recoveries applied locally

Evan authorized adding27 verified October13-supported early-November recoveries. November453 (426 baseline+27); YTD16,492 (16,465+27). Same membership ID/golfer/club; Inactive October13, Active November2, return November1–2, earlier expiry >30days before return. Rebuilt underlying cells and all club/creation-year/membership-age rankings, monthly/cumulative totals and QA. Candidate partition1,020=453 longer-lapse+490 within30+77 unclassified. No other older-only conflicting candidates included. Both unified root and lifecycle runtime data updated; earlier months unchanged. This supersedes the earlier426/104 count notes without deleting their historical provenance. Timing limitations remain documented. Backup in legacy backups/recovery-before-453-2026-12-02; report reports/recovery-november-2026-supplemented.json. User-visible recovery page verified453/16,492. No publication or changes to old standalone GC deployment.


## December 2 — November getahandicap local refresh

Retained GA4 property331309674 / Get a Handicap - Overview_Eb / Get a Handicap segment / closed seven-step funnel. November active users by step:34,816 /15,457 /7,947 /5,243 /4,694 /4,572 /3,779, 100% data. Jan–Nov cumulative completed112,880 and Dec2025–Nov2026 completed116,426 are independent full-window queries, not monthly sums. GA4 sampling6.9% and6.6%, recorded in notes and private UI evidence. November channel breakdowns and YTD/rolling channel rows refreshed from same exports; unique channel users may overlap. Hostname-exact traffic exploration: sessions125,457, homepage /39,596 sessions/39,208 engaged, /payment9,422/9,279, /aga-search27,196, /profile-lookup12,939. Weighted homepage bounce0.9799%, payment1.5177%; 100% available data. Earlier monthly history retained; historical October engagement break remains disclosed. November period selectors, KPI/YTD11months, funnel/health, transition/channel trends and traffic tables updated locally. Sources and hashes in data/processed/getahandicap_refresh_2026-12-02.json; raw CSVs retained privately in legacy data/raw/ga4/2026-12-02. Validation check_gah_november_2026.cjs covers partitions, independent cumulative totals, channels, rates and history preservation. No publication.


## December 2 — NGF October and pending offseason/Challenges exports

Installed October2026 NGF national report, United States row page2: monthly+3.1%,YTD+0.4%. Public Access+3.4% is a separate row and is not national total. Independent pypdf/pdfplumber parsers agree; archived PDF SHA256 be59254abb9d8a67da1cc6b5955d19786a667bbdb5654c2d75c9e16f31652267 in legacy data/raw/ngf/2026-12-02. Prior45 reports unchanged; November not published on NGF index at retrieval. Scores vs Rounds latest matched monthOctober, AGA Regular GHIN scores75,893,160 vs74,466,518 (+1.9158%) and NGF+0.4% YTD. Validation92 monthly/YTD report matches; browser verified. Local only.

Fresh Offseason/Challenges exports absent from Downloads. Prepared read-only legacy sql/refresh_2026-12-01/10_offseason_november_2026.sql (November1–30 only, raw flags preserved, ID-based course locations included; no extra location query) and08_challenges.sql (current full counters and course lookup bundle; completed-month consumer cutoffNovember30; mutable counters cannot be refreshed from November-only-created challenges). Evan executes in DBeaver. Current OffseasonNovember16 and ChallengesNovember13 payloads remain unchanged pending returned exports. Match offseason golfers to December1 membership snapshot, preserve prior Octoberpartition, replace November, retain unmatched and unknown geography. Existing illustrative1.05% offseason share must not be represented as a verified November share; resolve actual same-scope denominator before updating it. No new export claimed executed or database-validated.


## December 2 — completed November offseason local refresh

Validated returned offseason_scores_2026-11.csv.csv:111,991 unique score IDs, no duplicates, November1–30 posted timestamps, one December2 extraction. Source SHA256 dd39f40bd35e848c96dbde14dea3c0e0c05ff9295f294cf8224ab378ace29b34. Excluded deleted/penalty records:2,381; eligible before AGA scope109,610. Matched primary-club affiliation to December1 membership snapshot; November non-test AGA population109,418 scores /68,916 distinct golfers across57AGAs. Preserved October26–31 historical partition and its prior membership attributes, including2 scores. Displayed whole available rangeOctober26–November30:109,420 scores /68,918 exact distinct golfers. Rebuilt daily/weekly/monthly and AGA/course/state aggregations; unique golfers independently deduplicated for each period and group. Course locations use ID-based source joins; unresolved memberships/geography retained in audit. Raw golfer/score identifiers remain private in legacy data/raw/offseason/2026-12-02. Removed stale illustrative1.05% share; same-scope full-period denominator is unverified, so UI shows a dash. Independent private-source checks passed daily counts, all-range/day/week/month uniques for57AGAs, location partitions, October preservation and absence of private IDs. Syntax and local browser review passed. Report:data/processed/offseason_refresh_2026-12-02.json. Challenges remains pending. Local only, no publication.


## December 2 — November Challenges local refresh

Returned bundle validated:2,230 envelope rows;1,160 unique challenge counter rows and1,068 lookup rows.53 diagnostic lookup duplicates collapsed only with identical primary-ID/name values. Deleted145, unverifiedAGA19, identifiedTest1 excluded;995 eligible challenges,781 courses,37 participating AGAs. Completed-month2026 starts793 throughNovember, including4 November starts. Current counters50,842 participations /18,159 ranked /157,829 scores; not distinct people or monthly activity. Snapshot statuses945 completed /47 active /3 upcoming. No missing course names; partialDecember starts omitted from monthly/YTDcharts. Preserved existing eligibility and partial2025 disclosure. Source and SHA256 archived privately in legacy data/raw/ghin/2026-12-02; aggregate report data/processed/challenges_refresh_2026-12-02.json. All4metrics/3modes and local browser checked. Local only, no publication.


## December 2 — authorized November NH renewal local update

Evan authorized earlier expiration eligibility snapshot for November NH renewal. Retained June1 recorded expirations substitute for missing September expiration snapshot; October expiry cohort, November renewal window, December2 Active-anywhere outcome. NH/indexed classification remains September golfer-detail status, not current status. NH eligible876=623 renewed+253 not renewed; renewal71.1187%, indexed82.1693%, gap11.0506pts. All-band eligible19,520. Current unique Active GC golfers554,421, NH25,729; unique people differ from554,672 membership rows. Earlier3cohorts retained unchanged; added cohort comparable=false and explicit sourceException. Older expirations can miss intervening renewal/date changes, so no claim of exact cohort completeness or matching comparable trend. Updated NH profile/charts/tables and source notes locally only. General on-time-renewal series unchanged. Private sources/hashes in legacy reports/nh_november_2026.json; aggregate report data/processed/nh_november_2026.json. No publication.


## December 2 — authorized November on-time renewal local refresh

June1 recorded expirations substitute for missing September eligibility snapshot with Evan’s explicit authorization. Existing on-time method retained: unique golfer IDs with November expiration regardless of source row status, renewed when Active anywhere December2. This differs from NH analysis’s October-expiry cohort/November observation window and active historical classification. November renewed 10740 /eligible 13232; rate 0.8116686819830713; not renewed 2492. Intervening expiration or renewal changes can alter eligibility; renewalComparable=false. Both runtime monthly datasets updated, previous months and other metrics preserved. Notes document substitution. Report data/processed/otr_november_2026.json; private source hashes retained locally. No publication.


## December 2 — October Paid Media local refresh

October Accelerate workbook B11:L32 reconciles exactly with Gupta October CSV at channel and total level. October spend53,001.75 /impressions3,343,153 /total clicks186,204 /conversions1,797 /CPA29.4946. Gupta linkclicks166,218 are a separate metric. Prior January–September history preserved, including documented channel discrepancies; workbook revised older months not applied. Jan–October spend702,869.75 /impressions98,423,711 /clicks2,540,426 /reported conversions33,440 /CPA21.0188. Updated monthly/YTD/funnel/channel views in both runtime copies. Source rows Facebook/Instagram do not identify influencer status; retain September influencer table with explicit coverage. November paid media unavailable, not zero. Rates recomputed from totals, no inconsistent subtotal CPC formulas. Advertising conversions do not verify GHIN payment. Raw files and hashes privately archived in legacy data/raw/marketing/2026-12-02. No change to Affiliate Marketing. Local only, no publication.
