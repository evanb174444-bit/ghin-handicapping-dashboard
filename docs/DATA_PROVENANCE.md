# Numerical history and source evidence

**Current through December 2, 2026:** Start with [the current monthly refresh runbook](MONTHLY_REFRESH_CURRENT.md). It supersedes older period/status statements below. November is installed locally, Paid Media/NGF through October; Affiliate attribution remains unresolved pending HubSpot. No publication. Preserve dated evidence below.

These records explain installed counts, differences between populations, source timing, and approved estimates. They are evidence, not instructions to repeat old processing steps. Use the current refresh process for new work. Dates and source counts below refer to their stated delivery, not today's database state.

The current display periods are listed in [OPERATIONS_HANDOFF.md](OPERATIONS_HANDOFF.md). Original raw exports remain private; related aggregate audits under reports/ retain their source hashes and reconciliation detail. A report or calculation not present in this checkout remains a legacy processing dependency; see PORTABILITY_INVENTORY.json and the ignored local environment file.

## April 2023 GC migration check — October 14, 2026

Evan suggested April for possible TheGrint influx. Current-extract earliest-2023-GC-join reconstruction: April29,973 joiners,12,496 migrators (41.7%),17,477 same-day new. Migrators spread across all30 days and57GC clubs; peak April20=796. January larger:14,702 migrators of19,400 (75.8%). Current club front_end_provider=GHIN for all April migrators; this is not historical golfer referral attribution and does not identify/exclude TheGrint origin. No single-day bulk batch established. Report reports/gc_2023_migration_months.json; script scripts/analyze_gc_2023_migration_months.py.

## GC migrator date comparison — October 14, 2026

Evan defines migrator as Golfer Creation Date strictly before GC Membership Creation Date (calendar date). Scanned all qualifying GC memberships in October 13 detail export; no status filter. Deduplicated golfer within membership-creation year/period using earliest qualifying GC membership date in that period. Jan–Sep cohorts: 2022 total92,235 / migrators11,797 (12.8%); 2023 total182,820 /67,226 (36.8%); 2024 total154,178 /30,408 (19.7%); 2025 total165,159 /31,979 (19.4%); 2026 total162,101 /31,397 (19.4%). Full years: 2022 13,949/103,848 (13.4%); 2023 70,053/197,336 (35.5%); 2024 33,201/170,810 (19.4%); 2025 35,269/184,481 (19.1%). 2026 includes460 with earlier creation day in same year, beyond prior-year31k measure; same-day130,703; one golfer has creation date after membership. Same-day is a classification by date, not historical channel validation. Existing-GHIN additions do not themselves prove cancellation of another membership or causal diversion. These are current-extract reconstructed cohorts, not historical snapshots. Report reports/gc_migrators_by_year.json; script scripts/analyze_gc_migrators.py.

## 2020 subgroup display correction — October 14, 2026

The prior manual correction affected All Members only, leaving the administrative spike visible in Regular Members. Fixed by omitting 2020 from AGA/All Associations subgroup charts and returning no 2020 subgroup prior-year comparison. No verified allocation of Steve’s corrected total among Regular, Junior, Unclassified exists; subtracting196,332 from Regular January would produce a negative count. Corrected All Members totals remain. Raw subgroup data preserved.

## GC acquisition definition reconciliation — October 14, 2026

Confirmed GC dashboard runbook uses membership creation date, while national acquisition stack used golfer_creation_date. October 13 detailed export with same qualifying GC clubs: 131,175 unique GHINs created Jan–Sep2026; 162,101 unique GHINs with GC membership created in period; 162,154 membership rows. Intersection 131,164. Membership-only group: 30,937 existing GHINs created before2026. Golfer-date-only group: 11. Difference between membership-row count and GC dashboard 161,556 is598, not fully reconciled; dashboard uses monthly snapshot history. Main 30K gap is a demonstrated definition difference, not evidence of omitted Central Comp/TheGrint records. Earlier speculation about Steve’s GC scope remains unconfirmed. Stack is new-to-GHIN golfers with GC affiliation, not all new GC memberships. Do not substitute new GC memberships into a stack of newly created GHINs without reconciling populations. Evidence: reports/gc_acquisition_date_reconciliation.json; script scripts/reconcile_gc_acquisition_dates.py. No chart or source data changes made during investigation.

## January 2020 manual adjustment — October 13, 2026

Evan explicitly requested removal of the flagged discrepancy from the default YTD chart. The 196,332 difference between raw AGA annual 678,301 and approved 481,969 is now subtracted from January 2020 in All Members, for AGA and All Associations. AGA January becomes 29,265; Jan–Sep 431,618; annual 481,969. Raw history preserved; display adjustment stored in data/processed/acquisition_adjustments.json. Monthly, YTD, annual, tables and prior-year comparisons use the correction. No individual membership records or population subgroups reclassified. Supersedes the earlier annual-only override limitation.

## GC pre-launch acquisition correction — October 13, 2026

Evan confirmed GC did not exist in 2020 or 2021. Acquisition GC segments must be zero for both years, regardless of current GC affiliation. Total acquisition counts are unchanged. Builder and processed GC data enforce this. From 2022, the current GC affiliation caveat still applies; this is not verified original acquisition-channel attribution.

## Trial conversion Creation Date check — October 13, 2026

Source: data/raw/ghin/trial_conversion_creation_dates_2026-10-13.csv.csv; query sql/ghin/24_trial_conversion_creation_dates.sql. 21 grouped rows, 2024 through September 2026. In 2025, 54,686 converted golfers with qualifying AGA membership have current golfer_creation_date equal to conversion date and a different trial created date. Another 24,123 have trial creation and conversion on the same day (ambiguous). These total 78,809 of 79,438 qualifying category counts (99.2%). Only 375 category counts have a creation year earlier than conversion year. 2,302 have no qualifying AGA membership on linked golfer_id. Aggregate categories are not independently deduplicated across categories. Results establish alignment of current Creation Date to conversion for most linked qualifying golfers, not historical mutation of date or GHIN ID. Do not assert trial conversions generally retain trial-start Creation Date. Dashboard unchanged.

## January 2020 acquisition investigation — October 13, 2026

AGA detail export: 225,598 January golfers versus later aggregate 225,597 (one-person unreconciled difference). January 2: 60,672; January 3: 125,752. Combined 186,424, or 82.6% of January. January 2 concentrations include Chicago District 42,425 and GAP 18,266. January 3 includes Maryland 45,546, Wisconsin 31,482, Indiana 24,878, Montana 23,899. Association groups overlap. This strongly supports bulk association loading/migration, but underlying administrative event not independently confirmed. No adjustment made. Hypothetically subtracting both days from aggregate 2020 total 678,301 gives 491,877 versus Steve 481,969; not a validated correction. Full diagnostics: reports/acquisition_jan_2020_diagnostics.json; script: scripts/analyze_january_2020.py.

## April–May 2025 acquisition investigation — October 13, 2026

AGA aggregate: April–May all golfers 128,649 (2024), 197,646 (2025), 146,071 (2026). Junior: 29,004, 101,444, 50,707. Regular: 99,100, 97,305, 95,708. Junior increase of 72,440 concentrates the 2025 spike; regular declined 1,795. Population groups overlap. Detail export points to Youth on Course/junior clubs across associations; top club increases vs 2024: SCGA Junior Club +6,075, GAP Youth on Course +5,248, YOC - Florida +5,032. Largest 2025 day in April/May: April 14, 9,105 distinct eligible golfers. Evidence does not establish whether records represent administrative imports or organic acquisition, or explain Steve’s filter. Detail export is one golfer higher in each of April and May than later aggregate. Dashboard left unchanged. Full group results and methodology: reports/acquisition_apr_may_diagnostics.json; reproducible scan: scripts/analyze_acquisition_spike.py.

## November 13, 2026 — GHIN Trials source

Source: data/raw/ghin/2026-11-13/trials_full_refresh_2026-11-13.csv, SHA-256 65dcee30feb6f3ce7902b79f15bef05d897a97bc3e4d23fce2cc5de7afb71917. 10,744 CSV rows: nine manifests and 10,735 aggregate data rows. Original CSV and SQL retained unmodified. Separate export reads at 15:15:45 and 15:30:57 America/New_York are preserved; not a frozen snapshot. Database label ghin2020pilot retained, without independently certifying the server mapping.

Completed monthly history spans June 2024–October 2026 (29 months, 87 event rows). October: 12,662 trials created / 5,076 signups / 14,246 trial starts. Jan–Oct 2026: 158,474 created / 81,338 recorded signups. Same-day candidate destinations reconcile month by month: GC 65,530; non-GC AGA 12,297; non-AGA 510; unresolved 3,001. Attribution rules unchanged; candidates are not certified paid destinations.

All-time source timing uses the dedicated five-group dataset and totals 200,667 conversions before November1. Cohorts created before November have 201,666 observed conversions as of November13; that includes later outcomes and must not be substituted for completed-month conversions. Current trial pools: 160,517 active / 103,991 inactive, Active precedence; two overlapping-status golfers reported separately by source.

Updated the local Trials page, October selector, monthly/YTD/annual chart labels and source notes, destination chart, timing groups, and linked home trial summaries. GPS and Challenges data unchanged. Saved source: scripts/import_trials_refresh_2026_11_13.py. Validation: reports/trials_refresh_2026-11-13.json and scripts/check_trials_refresh_2026_11_13.cjs. Source partitions, unique aggregate keys, month coverage, cohort partitions and raw-to-event bridges verified; nine chart-mode checks and local browser controls passed.

November 13, 2026: Renamed the Trials headline labels to Trials Converted and Conversion Rate at Evan’s request. Dates, values and definitions unchanged.

November 13, 2026: Evan explicitly directed cutting headline Trials Converted and Conversion Rate off at October31. Headline values now use completed monthly event history: 462,033 created, 200,667 signups, 43.4%. Both totals use the same cutoff. Post-cutoff observed cohort outcomes remain archived but are not used in these headlines; current trial-pool snapshots retain their truthful November13 date.

## November 13, 2026 — Advanced GPS source

Source: data/raw/ghin/2026-11-13/gps_2026-11-13.csv, SHA-256 30269dd71186263d74b6b2d48a7dd7a218903452c38be005eb33c0287f71d42f. 512 CSV rows: four manifests / 508 aggregate rows (30 active reconciliation groups, 474 activity groups, three tenure cohorts, one explicit renewal-status aggregate). Envelope extraction time 2026-11-13 16:06:40.996 -0500, America/New_York; original source, query and manifest definitions retained. Database label is ghin2020pilot; server mapping not independently established.

November13 snapshot: 102,484 active-flagged unique golfers = 102,118 current-date coverage +158 outside dates +208 missing dates without a current range. Reconciliation, active tenure population and explicit renewal-status active totals agree. Active subscription rows102,502; golfers with multiple active rows15. Date-quality partitions and tenure bands reconcile for all three overlapping cohorts; on/off/unknown statuses reconcile to active golfers.

Completed monthly charts end October31,2026. Jan–Oct2026 new28,763 /renewed64,910. October new1,915 /renewed4,294 /canceled179 /expired178. Partial November retained only in the raw/full-history and established lifetime totals, labeled as throughNovember13. Current subscriber/tenure state is November13, not an October31 snapshot. All existing counting methods retained: activity statuses are record counts grouped by creation month, not verified payments or certified historical active subscribers. Tenure is time since retained initial date, not verified continuous enrollment.

Updated Advanced GPS cards, October highlights, Monthly/YTD/Annual controls and dates, tenure figures/notes, and home GPS cards. Trials data and October31 headline cutoff are unchanged; Challenges unchanged. Source importer scripts/import_gps_refresh_2026_11_13.py; validation reports/gps_refresh_2026-11-13.json and scripts/check_gps_refresh_2026_11_13.cjs. Twelve chart-mode checks and local browser review passed.

## November 13, 2026 — GHIN Challenges source

Source: data/raw/ghin/2026-11-13/challenges_2026-11-13.csv, SHA-256 96b6aa00f9fc84cb822da75f557bc4676ecd90aa0d15cb05e57d151f5db7672f. 2,231 CSV rows: two manifests /1,159 challenge rows /1,070 name-lookup rows. Extraction2026-11-13 16:36:20.879 -0500, America/New_York. Original CSV, SQL and manifests retained. Database labelghin2020pilot does not independently certify the server mapping.

Preserved national scope: active non-test verified AGAs from association_scope_lookup; deleted challenges and explicit test IDs129/933 excluded. Partition:994 eligible,145 deleted,19 outside verified AGA scope,1 explicit test. This differs intentionally from the GC consumer's scope. 56 duplicate diagnostic course_num-join lookup rows were collapsed only after confirming identical primary course identity/name. All994 eligible names/course names resolve; actual join remains crs_courses.id.

November13 snapshot:994 challenges /50,648 participations /18,016 ranked participations /156,531 scores /36 participating AGAs /780 distinct courses. Statuses:920 completed /71 active /3 upcoming. January–October2026 starts789; October32. Current counters and detail tables include all eligible records, including future scheduled starts. Completed-month charts stop October31. Participations/scores grouped by challenge start month are current challenge counters, not monthly golfer or score-posting activity. Historical2025 coverage remains partial from March14; available-total changes remain marked as non-comparable full periods.

Duration analysis recomputed from721 completed2026 challenges, with all in exactly one day-range band. Highest average participation remains10–12weeks (159.7); highest ranked rate8–10weeks (48.2%,138 challenges). Winners are now calculated dynamically rather than fixed editorial labels. Date labels, charts, counters, AGA/site tables and source notes refreshed; Trials and GPS payloads unchanged. Validation: reports/challenges_refresh_2026-11-13.json and scripts/check_challenges_refresh_2026_11_13.cjs;80 monthly values,12 chart modes, aggregate partitions, regional filtering and local browser review passed. Importer: scripts/import_challenges_refresh_2026_11_13.py. Old build_challenges_data.py still targetsOctober3; do not rerun it for this delivery.

## November 13, 2026 — current GC data port to national GHIN dashboard

The GC Membership Totals layout is retained and now reads the owning GC project’s November 2 snapshot / completed October activity. Active memberships 550,660; October new memberships 8,332; YTD new memberships 169,888. Copied membership, segmentation, retention and recovery JSON unchanged, with source hashes in `reports/gc-port-2026-11-13.json`. Imported current association adapters and their reconciliation controls. Original monthly headline totals and observed association counts remain distinct; November 2025 reconstructed association base is 436,675 versus original historical headline 438,198. Estimates, unclassified recovery records and authorized June expiration substitution remain identified in notes.

Native GC Acquisition retains its distinct-golfer method and chart format. January–October 2026 rebuilt from existing verified November 3 national membership detail (10,279,905 scanned rows), not substituted with GC monthly membership counts. 170,410 distinct 2026 joiners (137,926 same-day new GHIN; 32,483 existing GHIN; one unknown); October 8,329. Pre-2026 history unchanged. Analytics/funnel sources retain their own source dates.

## November 16 — Get a Handicap funnel through October

Funnel-only refresh at Evan’s clarified scope. Existing GA4 property331309674 / Get a Handicap - Overview_Eb / Get a Handicap segment / seven-step closed funnel retained. Original CSV exports archived under data/raw/ga4/2026-11-16 with source hashes in reports/getahandicap_funnel_refresh_2026-11-16.json. September completed-registration users7,007; October5,273. Jan–Oct cumulative108,943; Nov2025–Oct2026 cumulative116,536. Cumulative values are separate GA4 runs, never sums of monthly uniques. Q3 cumulative:103,247 completed /117,388 Payment /1,045,984 Landing. Monthly reports show100% available data; GA4 reports7.1% sampling for Jan–Oct and6.6% for Nov2025–Oct2026; Q3 also flagged sampled. Source consent-only exploration notice retained in Data notes. Earlier funnel history unchanged.

## November 16 — Get a Handicap traffic-source widget

Added below the funnel and health cards using the already archived GA4 funnel exports. October compares September/October landing-page users, completed-registration users and completion/landing conversion rates by session default channel group; other available funnel periods show their own source rows. Top6 default, expandable to all14 channels; follows the funnel period selector. The Paid Search callout uses40,612→1,551 landing-page users (-96.2%). No synthesized Paid total or stacked100% chart: channel-level unique users overlap and do not partition the GA4 unique Total row. Missing channels remain unavailable. Cumulative views keep GA4 sampled labels. Earlier funnel/traffic data and other dashboard payloads unchanged. Source and browser checks: reports/getahandicap_sources_2026-11-16.json and scripts/check_gah_sources_2026_11_16.cjs.

## September–October posting mix import — November 6, 2026

Imported `scores_posting_mix_sep_oct_2026.csv.csv` from Downloads. Archived unchanged under `data/raw/scores/2026-11-06/`; SHA-256, four source timestamps (12:14:09.134–12:39:47.629 -0500), row count34,806 and checks are in `reports/scores_incremental_2026-11-06.json`. No single frozen snapshot is claimed. Query source: `sql/scores_refresh_2026-11-06/01_scores_sep_oct_2026.sql`.

No duplicate aggregate keys. Exactly September/October; counts, flags and methods validated. Deleted/penalty eligibility follows supplied SELECT; 770 test scores excluded locally. September7,986,079; October6,950,022. YTD January–October79,957,035 (+2.4062% vs same2025 months); October+4.6127%. All scope/population methods, breakdowns and association totals reconcile. Installed January2025–August2026 and earlier history preserved exactly. No GC breakdown inferred.

## September–October demographic import — November 6, 2026

Imported `scores_demographics_sep_oct_2026.csv.csv`; unchanged archive in `data/raw/scores/2026-11-06/`. 282,942 unique aggregate rows; 29 source timestamps17:31:49.886–17:41:01.787 -0500. Exactly September/October, nonnegative counts and valid flags; no duplicate dimension groups. SHA-256, every capture timestamp, source reconciliation and YTD demographic totals: `reports/scores_demographics_incremental_2026-11-06.json`. Preserve batches rather than claiming a single frozen snapshot.

Non-test totals September7,986,075 and October6,949,981, respectively4 and41 below the earlier posting-mix export. Independent scope/population classification differences are retained (maximum absolute selected-month difference54). All six demographic dimensions and association sums reconcile to their own source totals. 770 test scores excluded. Existing demographic months were preserved exactly; all headline/posting totals, posting association history and pre-2025 history unchanged. Full demographic YTD79,957,107 differs from headline79,957,035 by72 because earlier separately sourced demographic history already differed by117, followed by the new -45 difference. No adjustment/rescaling or fabricated balancing rows.

Age, gender, public/private and club-group charts now cover Jan–October2026, with matched Jan–October comparisons. Posting-index notes reference the current November3 membership baseline. Scores Explorer remains October21 with October13 memberships and was not refreshed. Importer: `scripts/import_scores_demographics_sep_oct_2026.py`; backup `backups/scores-before-demographics-2026-11-06/`. Local browser checked four demographic totals, October labels, YTD comparison cutoff, International/Regular filters and no console errors.

## November 6, 2026 — Scores Explorer refresh

Imported score_participation_2026-11-06.csv.csv: 3,825,075 rows, unique by population/golfer, zero duplicate keys or unexpected populations. Non-trial: 3,665,462 golfers (820,525 zero; 605,228 with 1–7; 2,239,709 with 8+). Trial: 159,613 golfers (131,424 zero; 27,375 with 1–7; 814 with 8+). The pools overlap by 38 golfers and are not additive.

Score created_at window starts January 1 and ends at each recorded execution time: November 6, 18:17:51.397–18:27:22.369 America/New_York, 383 timestamps. This includes partial November and is not one frozen read; monthly totals/composition/associations remain completed October. Membership attributes use the November 3 archive. Unmatched current-eligibility golfers remain in overall totals with actual score bands: 3,259 non-trial and 1,893 trial; matched-attribute selections exclude these unknown affiliations. Trial counts include all qualifying YTD scores for currently eligible golfers, not trial-flagged-only scores. Club Group GC Clubs selects matched GC membership rows.

Private raw source archived at data/raw/score_participation_2026-11-06/. SHA-256: 4befb7f852caa3e4023c96d775e646a2610ac05fd90a708d872fb5d06febed3d. Builders: scripts/build_score_explorer_2026_11_06.py (--trial); scripts/install_score_explorer_2026_11_06.py. Source audit: reports/score_participation_intake_2026-11-06.json; per-population validation reports retain all capture timestamps. Only anonymous grouped patterns embedded.

## November 7, 2026 — 50+ Scores Explorer band

At Evan's request, split 25+ into mutually exclusive 25–49 and 50+ score bands. The five bands are 0 / 1–7 / 8–24 / 25–49 / 50+. Source remains the November 6 participation export, with November 3 membership attributes and unchanged score eligibility. No new query or export. Non-trial counts: 820,525 / 605,228 / 1,043,019 / 715,788 / 480,902. Trial counts: 131,424 / 27,375 / 766 / 41 / 7. The upper two bands sum exactly to the former 25+ bucket; source score totals, golfer totals, membership cells and unmatched populations are unchanged. Cards, stacked bars, grouped tables and percentage sorting use all five bands. Validation: reports/score_explorer_five_bands_2026-11-07.json.

## November 2, 2026: combined database intake and authorized older-source continuation

Evan authorized proceeding with the existing missing-expiration coverage and continuing the prior older-source substitution approach for this update. This does not authorize inferred expiration dates, imputation, or a default exception for later months.

- Import a combined GC-only query export with `python3 scripts/import_combined_gc_snapshot.py /path/to/export.csv --captured-on YYYY-MM-DD`. The unchanged source and SHA-256, actual capture range, derived legacy CSVs, and manifests stay in ignored `data/raw/YYYY-MM/`. Do not backdate the November 2 snapshot to November 1. NHM is normalized to NH only in the derived input; original values remain archived.
- The November export has 827,529 unique membership records across the established 57 GC clubs: 550,660 Active and 276,869 Inactive. Missing expirations: 128 Active and 69,052 Inactive. No memberships were dropped for missing expirations. Query source identifies as `ghin2020pilot`; source timezone and transaction consistency remain unconfirmed. The export has 83 batch capture timestamps across approximately one minute; record the range truthfully.
- November renewal eligibility and October recovery classification use the June 2026 expiration file, with report-specific authorization and its verified SHA-256 in `renewal_source_override.json` and `recovery_source_override.json`. Missing dates and negative lapse intervals are unclassified and excluded from both recovery buckets. This delivery retained previously authorized early-year models; its later direct counts were not newly modelled. This is a partial direct file count using an older source, not complete exact coverage.
- October results: 668 over-30-day recoveries, 699 within-30-day returns, and 100 unclassified cases, reconciling to 1,467 return candidates. YTD recovery totals sum archived months and retain existing historical estimates.
- Rolling retention uses the saved `data/raw/2025-11/Current Month_GC Golfer Clubs.csv`. One malformed row has extra values after the identifiers/status columns; a derived three-column input preserves every validated golfer ID, club ID and status without dropping any membership. Keep the original unchanged. Its 386,772 Active membership rows (386,604 distinct golfers) differ from the historical headline November 2025 count of 438,198. Preserve source counts without scaling and disclose this difference in the association view and QA.
- November NH analysis uses August Handicap Index classification, September expirations recorded in June, October as the renewal window, and November current status. Preserve the cohort as non-comparable because its expiration source was substituted. Monthly charts include all saved cohorts, connect only comparable cohorts, and show substituted cohorts as separate hollow markers. Currently only July is a standard comparable cohort.
- Trials, marketing, and association acquisition keep their last supplied source periods; do not relabel those older datasets as October refreshes.

## November 2 follow-up: authorized retention reconstruction

After confirming that the November 2025 raw archive omits memberships present in neighboring snapshots, Evan authorized proceeding with the October/December reconstruction. It preserves every observed November status and adds only golfer/club memberships absent in November that are Active in both October and December. It never overwrites an observed Inactive status, never matches by golfer alone, and does not infer event dates. Original files remain unchanged; the derived base and source-hash authorization manifest stay local in `data/raw/2026-11/`.

The reconstructed cohort has 436,675 Active membership rows (386,772 observed + 49,903 added), or 436,493 distinct active golfers. Of those golfers, 358,464 are Active in the November 2, 2026 snapshot: 82.12365%, displayed as **82.1% reconstructed estimate**. This supersedes the provisional 82.0% based only on the incomplete raw file. The estimate assumes no intervening lapse/return for the added records. It remains 1,523 membership rows short of the historical headline 438,198 and must not be called an exact reconstruction. The stricter same-expiration sensitivity check is also 82.1% rounded.

The Summary and Retention values remain reconstructed estimates. Association date headers follow the specific wording exception below while retaining provenance in notes. The historical headline series remains unchanged. This is a report-specific exception, not a default reconstruction method.

## Association header wording approved November 2, 2026

Evan requested explicit snapshot-date labels on the association membership summary cards and table columns: “As of November 1, 2025” and “As of November 2, 2026.” Remove visible “estimate” / “est.” labels from these association headers. Preserve reconstruction provenance in the supporting notes and data metadata. This header exception affects wording only; counts and reconstruction provenance remain unchanged. Estimate labels remain in the other dashboard modules.

## Authorized short-lapse YTD estimate

Evan authorized populating the within-30-day YTD card with a model. For January–April 2026 only, multiply each month's existing estimated over-30 recoveries by that same month's 2025 classified within-30 / over-30 ratio; round once per month. This assumes the lapse mix transfers between years. `apply_historical_short_model` in `scripts/recovery_grace.py` records inputs and flags each modeled month. Keep May–September direct counts unchanged and keep later-month unclassified cases excluded. This supersedes the earlier instruction to leave the 2026 within-30-day YTD card unavailable. Explain estimates in the page footnotes; do not automatically model future months or 2025 Q4 short-lapse counts. The direct historical rebuild reapplies this approved model so it is preserved.

## November3 approved May1 participation approximation

Evan explicitly instructed using8,136 for May1 as close enough to participations. Use the historical unique-golfer count as an approximate participation baseline, flagged participationsApproximate with source provenance; do not reclassify its source as measured participations. Chart displays ~8K. Growth to50,449 is approximately520.1% and is based on this approved approximation. Importer preserves this exception. This supersedes omitting May1 from the participation trend.


## November 25, 2026 — acquisition access filter, local review

Evan authorized Public/Private/Unknown filters for the New Golfers Created by Year tile for 2021–2026, accepting the small historical reconciliation differences while preserving existing overall totals. All Access Types continues to use the original history, GC segments, corrections and annual overrides without alteration. The summary KPIs remain independent of the chart-only access selection.

Filtered aggregates use distinct GHIN numbers by v_golfer_clubs.golfer_creation_date after the selected membership association, member type and access filters. They include qualifying Active and Inactive memberships and use the existing access-classification precedence. Historical filtered data for 2021–2025 uses the October 13 membership snapshot; 2026 uses November 3. Current club affiliation is not verified original acquisition channel. Public, Private and Unknown selections may overlap; they must not be added to reconstruct All Access Types. GC is Public; GC-only and Exclude GC remain available.

2020 remains unchanged under All Access Types and is omitted when access is filtered. The approved January 2020 aggregate correction has no verified individual-record access allocation and is not distributed among Public/Private/Unknown. Source history and status rules are unchanged. This local implementation is not publication authorization. Verification: scripts/check_acquisition_access.cjs compares every original chart selection with the committed baseline and checks filtered counts, missing years, future months and GC combinations.


## November 25, 2026 — cumulative acquisition shift interpretation

Evan explicitly asked to preserve this interpretation for future storytelling: GC acquisition has largely coincided with a shortfall in acquisition through non-GC AGA clubs, with modest combined acquisition above the previous pace. This is a cumulative comparison, not a subtraction of annual endpoints and not existing members lost.

Scope is AGA-affiliated, Regular, Public; NEW NEW GHIN golfers by golfer_creation_date; January–October in each year. Use the stated rounded 2021 baseline of 234,000 per year. Projecting that pace over the five measured periods 2022–2026 gives 1,170,000. Observed non-GC acquisition totals 598,607, a shortfall of 571,393. Observed GC acquisition totals 637,569 (95,074 + 127,398 + 134,274 + 142,404 + 138,419). Combined acquisition is 1,236,176, or 66,176 above the fixed baseline, averaging 13,235.2 per January–October period. In conversation this was described as roughly 70K over five years or 13K per year. The non-GC shortfall is about 90% of observed GC additions.

The baseline uses rounded 234,000 by Evan's instruction; exact 2021 observed acquisition was 233,801. These are not full-calendar-year counts. The 66,176 is observed combined acquisition above a constant-baseline scenario, not experimentally established incremental acquisition caused by GC. Source snapshots classify current club affiliation, not verified original signup channel; count overlapping GC/non-GC golfers in GC once under the existing stack rule. No dashboard tile, source classification, metric methodology or publication was authorized by the request to remember this.

Suggested communication: GC recorded about 638K new golfers across the five measured periods, while non-GC AGA acquisition was about 571K below the 2021 pace. Combined acquisition exceeded that baseline by about 66K, or 13K per year. A comparison of two cumulative bars (projected 2021 pace versus actual 2022–2026, actual split into non-GC and GC) would show the distinction between channel growth and combined growth. Any proposed new tile remains a review decision.


## November 30, 2026 — GHIN banner section (local review)

Added GHIN → Banner Impressions using the preserved `data/processed/ghin_app.json` monthly aggregates (April 2025–June 2026). The monthly selector uses January–June 2026; YoY is unavailable where corresponding 2025 months are missing. Active users remain GA4 app users, not membership counts. No monthly unique users are summed. The separate November 2–29, 2026 reading is 4,912,365 Permanent_Sentry_Display events, directly verified in the GHIN Mobile App GA4 property 190687937 event report on November 30 (100% available data). It is labeled as a 28-day observation, not a completed month. July–October monthly data remains unavailable pending import. No publication performed.


## November 30, 2026 — completed-month app analytics extended through October

Extended GHIN App Performance monthly history with July–October 2026 from GA4 property 190687937. Banner Permanent_Sentry_Display events: 4,657,999; 4,330,524; 3,180,900; 4,378,181. Session_start event counts: 22,488,706; 22,150,869; 17,556,052; 16,314,764. Both series verified against the event report with Month secondary dimension and 100% available data; sums reconcile to 16,547,604 and 78,510,391. Whole-property Active users from monthly Advisor results: 2,831,691; 2,855,870; 2,589,574; 2,505,310. These are Active users, not the event-report Total users. Preserved April 2025–June 2026 and saved Q2 figures. October is the default; chart labels use month names. Removed the separate November 28-day card from the view to keep monthly reporting through October. Private source evidence is archived in the legacy workspace under data/raw/ga4_app_2026-11-30. No publication.


## November 30, 2026 — App Performance chart controls

App Performance uses the existing trialPanel, chart toggle, year legend and Show data disclosure components for Banner Impressions, Active App Users and Total Sessions. Each chart has independent YTD / Annual Totals / Monthly controls. Event totals sum available monthly counts; April-start 2025 and October-ending 2026 are labeled partial where appropriate, without full-period YoY labels. Monthly user counts are never summed: Active App Users defaults to Monthly; YTD/Annual explicitly remain unavailable pending distinct-period GA4 retrieval. Existing Q2 reference is collapsed. No metric source changes or publication.


## November 30, 2026 — completed January–March 2025 app history

Retrieved GA4 property 190687937 January–March 2025. Monthly Permanent_Sentry_Display counts: 1,907,925 / 1,724,152 / 2,942,526; total 6,574,603. Monthly session_start counts: 7,999,493 / 8,761,007 / 12,325,559; total 29,086,059. Both verified against event-report Month tables using 100% available data. Whole-property monthly Active users via Advisor: 1,563,676 / 1,642,247 / 2,062,998. Private source snapshots preserved alongside the prior November 30 GA4 evidence. Earlier April–December 2025 and 2026 values remain unchanged. YTD now compares Jan–Oct for both years; removed obsolete April-start notes and enabled matching-period event YoY labels. Annual retains full 2025 vs partial Jan–Oct 2026. Monthly users are still not summed into unique period users. Local review only.


## November 30, 2026 — actual GA4 YTD active users

Retrieved whole-property Active users for January 1–October 31 separately: 2025 = 8,539,486; 2026 = 9,154,674. Source: GA4 GHIN Mobile App property 190687937 Advisor data result, no event/platform/country filter. Counts are deduplicated by GA4 across each entire window, not monthly sums or Total users. Installed in ytdActiveUsers and changed Active App Users default to YTD. Monthly history and other metrics unchanged; annual unique users remain unavailable. Private source evidence archived with November 30 GA4 intake. Local review only.


## November 30, 2026 — annual Active App Users view

Retrieved GA4 whole-property Active users for January 1–December 31, 2025: 9,872,487. Installed in annualActiveUsers alongside the existing Jan–Oct 2026 count of 9,154,674, labeled partial year. Counts deduplicate over each full displayed window; no sum of monthly users. Annual has no YoY percentage because periods differ. YTD remains the like-for-like Jan–Oct comparison. Private GA4 Advisor source snapshot archived with the November 30 intake. Local review only.


## November 30, 2026 — logo/banner impressions and clicks selectors

Added independent Logo/Banner selectors to impression and click chart titles and YTD headline tiles; corresponding headline/chart share placement state. Added Banner Clicks headline and chart. Imported monthly Sentry_Logo_Display, Permanent_Sentry_Click, Sentry_Logo_Click from GA4 Event name + Month CSVs for full 2025 and Jan–Oct 2026. Both reports use 100% available data. Permanent_Sentry_Display monthly values in these exports exactly match installed history. 2026 totals reconcile: logo displays 752,199,110; banner clicks 242,260; logo clicks 1,563. Event names are separate selections and are never added together; Sentry_Clicks and Sentry_Total_Impressions are not included. Source CSVs archived privately with SHA metadata in ghin_app.json. YTD compares Jan–Oct; Annual retains full 2025/partial 2026; monthly and Show data reflect selection. Local only.


## November 30, 2026 — integrated App Performance headlines

Removed the separate six-box KPI summary. Each of four chart cards now contains its selected metric’s Jan–Oct 2026 total, YoY change and Jan–Oct 2025 comparator above the plot. Impression/click dropdowns update the embedded headline and chart together. Headline explicitly stays YTD when switching chart views to Monthly or Annual Totals; those plots retain their own source periods. No source or metric changes; local review only.


## November 30, 2026 — full-year 2024 Sentry Sponsorship history

Added all twelve months of 2024 for Permanent_Sentry_Display, Sentry_Logo_Display, Permanent_Sentry_Click, Sentry_Logo_Click and session_start using full-year GA4 Event name + Month CSVs with 100% available data. Jan–Oct sums reconcile to previously verified counts: banner impressions 39,495,071; logo impressions 785,080,980; banner clicks 446,651; logo clicks 2,034; sessions 154,564,215. Event YTD is derived by filtering the full-year monthly records to January–October. Active users uses twelve monthly GA4 results, separately queried annual users 9,461,109, and separately verified Jan–Oct users 8,281,117; no monthly-user summation. Added 2024 to all four chart year selectors and Monthly/YTD/Annual views. Defaults remain YTD, headlines remain 2026 vs 2025; year-bar YoY labels include 2025 vs 2024. Private source archive includes original CSV hashes. Local review only.


## November 30, 2026 — reviewed release presentation

Final tab label: Sentry Sponsorship. Four chart cards: Sentry banner/logo impressions, Sentry banner/logo clicks, Active App Users, and Total Sessions. Impression/click titles are dropdowns; all charts retain YTD / Annual Totals / Monthly and Show data controls with 2024–2026 year selectors. Removed the separate headline KPI block, standalone YTD totals and top YoY badges after review. Values and matching-period YoY changes appear above year bars; annual change labels are shown only when the two displayed periods match. No combined total across Sentry event labels. November 30 user authorized committing/pushing the reviewed dashboard changes to the maintained USGA Azure repository. This records repository publication authorization, not hosted deployment verification.


## December 2 — November Sentry Sponsorship local refresh

GA4 GHIN Mobile App property190687937; Nov1–30 report uses100% available data. Events: Permanent_Sentry_Display5,323,596; Sentry_Logo_Display24,687,104; Permanent_Sentry_Click15,382; Sentry_Logo_Click67; session_start13,858,788. Separate whole-property Active users: November2026=2,254,243; Jan1–Nov30 2024=8,744,681 /2025=8,992,834 /2026=9,796,998. These are separately deduplicated periods, never monthly sums. Earlier monthly observations/full2024–2025 annual users retained. Annual2026 users reuse Jan–Nov partial-period count. Event YTD recomputed from January–November monthly records; CTR from total clicks/total impressions, not monthly-rate averages. Earlier observed clicks remain event counts, with December spikes still under investigation. Evidence privately archived legacy data/raw/ga4_app_2026-12-02; SHA fingerprints recorded in ghin_app.json. Updated five tiles (banner/logo impressions, clicks, CTR, active users, sessions), all view/date labels and three-year like-period comparisons. Thirty chart/placement modes and browser totals/selectors verified. Local only; not published.


## December 2 — November getahandicap local refresh

Retained GA4 property331309674 / Get a Handicap - Overview_Eb / Get a Handicap segment / closed seven-step funnel. November active users by step:34,816 /15,457 /7,947 /5,243 /4,694 /4,572 /3,779, 100% data. Jan–Nov cumulative completed112,880 and Dec2025–Nov2026 completed116,426 are independent full-window queries, not monthly sums. GA4 sampling6.9% and6.6%, recorded in notes and private UI evidence. November channel breakdowns and YTD/rolling channel rows refreshed from same exports; unique channel users may overlap. Hostname-exact traffic exploration: sessions125,457, homepage /39,596 sessions/39,208 engaged, /payment9,422/9,279, /aga-search27,196, /profile-lookup12,939. Weighted homepage bounce0.9799%, payment1.5177%; 100% available data. Earlier monthly history retained; historical October engagement break remains disclosed. November period selectors, KPI/YTD11months, funnel/health, transition/channel trends and traffic tables updated locally. Sources and hashes in data/processed/getahandicap_refresh_2026-12-02.json; raw CSVs retained privately in legacy data/raw/ga4/2026-12-02. Validation check_gah_november_2026.cjs covers partitions, independent cumulative totals, channels, rates and history preservation. No publication.


## December 2 — NGF October and pending offseason/Challenges exports

Installed October2026 NGF national report, United States row page2: monthly+3.1%,YTD+0.4%. Public Access+3.4% is a separate row and is not national total. Independent pypdf/pdfplumber parsers agree; archived PDF SHA256 be59254abb9d8a67da1cc6b5955d19786a667bbdb5654c2d75c9e16f31652267 in legacy data/raw/ngf/2026-12-02. Prior45 reports unchanged; November not published on NGF index at retrieval. Scores vs Rounds latest matched monthOctober, AGA Regular GHIN scores75,893,160 vs74,466,518 (+1.9158%) and NGF+0.4% YTD. Validation92 monthly/YTD report matches; browser verified. Local only.

Fresh Offseason/Challenges exports absent from Downloads. Prepared read-only legacy sql/refresh_2026-12-01/10_offseason_november_2026.sql (November1–30 only, raw flags preserved, ID-based course locations included; no extra location query) and08_challenges.sql (current full counters and course lookup bundle; completed-month consumer cutoffNovember30; mutable counters cannot be refreshed from November-only-created challenges). Evan executes in DBeaver. Current OffseasonNovember16 and ChallengesNovember13 payloads remain unchanged pending returned exports. Match offseason golfers to December1 membership snapshot, preserve prior Octoberpartition, replace November, retain unmatched and unknown geography. Existing illustrative1.05% offseason share must not be represented as a verified November share; resolve actual same-scope denominator before updating it. No new export claimed executed or database-validated.
