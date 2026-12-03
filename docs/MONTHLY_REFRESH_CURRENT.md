# Monthly refresh runbook and December 2 closeout

Updated December 2, 2026. Read this before older dated handoffs. This is the current status of the November local refresh and October external reports. Earlier dated notes remain provenance, not current instructions. Nothing from this refresh has been published.

## Ownership and publication

Maintain `/Users/EvanBelfi/Documents/Projects/GHIN-Unified-Dashboard`. The legacy `/Users/EvanBelfi/Documents/GHIN Handicapping Dashboard` holds private sources, processing scripts, backups and reports and remains a dependency. Its `gc-dashboard-summary/` is obsolete. The maintained unified repo’s `gc-dashboard-summary/lifecycle/index.html` and JSON assets ARE the embedded GC runtime. Do not independently update the old standalone GC deployment as a substitute.

Azure repository: USGA-GHIN/GHIN-Unified-Dashboard. Evan confirmed production URL `https://ghindashboard.usga.org/Handicapping%20and%20GHIN%20Dashboard.html`. Kai supplied production host `https://white-island-058ee010f.8.azurestaticapps.net/` and dev host `https://agreeable-plant-044f0aa0f.4.azurestaticapps.net/`. These are user-reported hosting details, not verification that current changes deployed. Evan also designated personal GitHub Pages as a dev review destination: `https://evanb174444-bit.github.io/ghin-handicapping-dashboard/Handicapping%20and%20GHIN%20Dashboard.html`. Supersedes “GitHub is never a destination.” Push only to explicitly authorized targets; a request to update locally is not publishing authorization. Repository upload and deployment are different outcomes. Do not record passwords.

## Stage 1 — DBeaver queries

Evan executes read-only SQL in DBeaver. Prepare SQL and validate returned files; do not claim direct database execution. Remote desktop inspection via Windows App timed out during affiliate investigation; the agent did not run SQL there.

Core sequence **01, 03, 04, 05, 06, 07, 08, 09** = **eight operational queries**. Keep numbering stable. Offseason **10** is a supplementary Stage 1 query when updating that section. Stage 2 collects the external reports below. No routine export 02.

| Export | Scope and handling |
|---|---|
| 01 Membership | Full current all-status national snapshot. Derive NEW NEW acquisition locally using view `golfer_creation_date`, distinct golfers after scope/type/access filters. No routine 02. |
| 03 Scores totals/mix | Newly completed month only. Preserve history; replace the returned month, never append overlapping aggregates. |
| 04 Score demographics | Separate from 03, newly completed month only. Audit independent extraction differences; do not rescale. |
| 05 Score participation | January 1 through execution, eligible golfers including zero scores. Current snapshot, NOT single-month activity. Quarterly cadence was discussed but not adopted; leave monthly for now. |
| 06 Trials | Newly completed-month events, timing, candidate destinations. Also refresh compact full creation-cohort outcomes and current pools. Replace old cohort outcomes, never add old and new outcomes. |
| 07 GPS | Current subscriber state and completed-month activity. Preserve prior activity. Keep active flags, date eligibility and explicit renewal labels distinct. |
| 08 Challenges | Full current counters and ID-based course lookup: old challenge counters/statuses change. Charts stop at completed month. |
| 09 GC | Full rich GC snapshot with approved GC scope and Archived membership/profile exclusions. Preserve expiration, Index/NH and status history for future retention. Not interchangeable with national 01 without proven equivalence. |
| 10 Offseason | Newly completed month, raw deleted/penalty flags and direct course-ID geography. Match current primary-club attribution; retain prior activity partitions and their attribution dates. |

For the next refresh after December closes, activity is December 1–31, exclusive January 1, 2027. Handle year boundaries deliberately, including YTD and comparison windows. Actual snapshot dates reflect execution. Search existing sources before requesting another query. Prepared SQL is not evidence of execution or an unattended refresh runner.

Downloads may have `.csv.csv` suffixes or ZIPs. Inspect contents, archive original bytes and SQL version, log hash/row count/size/database/timezone/extraction range. `ghin2020pilot` alone does not establish environment. Run heavy exports sequentially. No arbitrary LIMIT or Active-only national filter. Never resave large sources through Excel.

## Stage 2 — Manual reports and external sources

After the DBeaver exports, collect these separately. Show Evan this checklist with the requested period and what is still missing; do not mix these reports into the numbered SQL sequence. Use the latest available reporting period, and retain each section’s actual coverage.

| Report / source | What to retrieve | Who gets it / cadence |
|---|---|---|
| Paid Media — Project Accelerate | Latest monthly workbook with channel spend, impressions, total clicks and reported conversions. Gupta channel CSV is an optional cross-check when available. | Evan retrieves the report. Latest supplied is October 2026; do not require November when unavailable. |
| Affiliate Marketing — HubSpot | Partner/referral attribution, registration or purchase dates, and a stable GHIN/membership identifier if available. Confirm the export/report and attribution definition first. | Evan obtains the appropriate HubSpot report/access. Source is still unresolved; do not assume promo codes identify affiliates or call pilot registrations paid conversions. |
| NGF rounds report | Latest national monthly PDF, including United States monthly and YTD changes. | Normally one month behind dashboard activity. Retrieve the public report directly when available; Evan need not export it from DBeaver. October is current for the November refresh. |
| GA4 — Sentry Sponsorship | New month’s banner/logo impressions and clicks, sessions, monthly Active users; separate full-window YTD unique Active users for each comparison year. | Retrieve directly through available GA4 access where possible; request a manual report from Evan only if access is unavailable. Never sum monthly Active users. |
| GA4 — getahandicap.usga.org | New month’s saved closed-funnel/partner-channel reports and exact-hostname traffic; separately queried cumulative YTD and rolling windows. | Retrieve directly through available GA4 access where possible; Evan supplies reports only if needed. Preserve saved segment, funnel steps, sampling and scope. |

Paid Media and Affiliate Marketing are the reports Evan needs to go obtain. NGF and GA4 also belong to Stage 2 because they are external sources, but collect them directly when access permits rather than asking Evan for unnecessary exports. Keep missing external reports on their last supported period; do not block validated Stage 1 local updates or fill missing months with zero.

Stage 1 and Stage 2 completion are source-intake milestones, not publishing approval. After both, validate/update locally, review actual coverage, remind Evan to back up membership and score-participation snapshots, and publish only on explicit authorization.

## Installed local coverage

| Section | Current result and period |
|---|---|
| National membership/acquisition | December 1 snapshot; acquisition through November. NEW NEW = GHIN creation, not club join. |
| GC membership/acquisition | December 2: 554,672 Active membership rows. November new membership rows 6,168; YTD 176,056. Unique Active GC people 554,421 are a separate unit. |
| Scores totals/mix | November 4,621,987; Jan–Nov 84,579,022. Separate November demographics 4,621,545: 442 lower, accepted timing drift; no scaling. |
| Score participation | Through December 2 execution; December partial. Nontrial 3,654,850; trial 162,632. Bands 0 / 1–7 / 8–24 / 25–49 / 50+. Unmatched records retain actual bands overall, excluded only from matched group filters. |
| National Trials | November created 11,243 / actual starts 12,615 / signup events 3,748. Jan–Nov created 169,717 / signup 85,086; retained all-event signup 204,415. Pools Active 162,571 / Inactive 105,856, overlap 2. |
| GC Trials | November candidate GC conversions 2,988; retained YTD 68,826. GC all-source history created 169,723 / signup 85,087 differs slightly from national retained history; do not force reconciliation by overwriting earlier months. |
| GPS | December 2 Active-flagged 103,000 = current-date 102,690 + outside-date 102 + missing-date 208. November new 2,047 / renewed 4,061 / canceled 128 / expired 163. YTD new 30,810 / renewed 68,971. |
| Challenges | December 2: 995 eligible challenges; 781 courses; 37 participating AGAs. Current counters 50,842 participations / 18,159 ranked / 157,829 scores. 2026 starts 793 through November, including 4 November starts. Status counts 945 completed / 47 Active / 3 upcoming. |
| Offseason | November AGA scores 109,418 / exact unique golfers 68,916, across 57 AGAs. Preserved 2 October scores: displayed Oct 26–Nov 30 range 109,420 / 68,918. Old illustrative 1.05% share removed; matching verified denominator unavailable, show dash. |
| Scores vs Rounds | NGF October national month +3.1%, YTD +0.4%. Matching AGA Regular GHIN Jan–Oct 75,893,160 vs 74,466,518 (+1.9158%). NGF normally lags one month: October is current for this refresh, not outstanding. |
| Sentry / getahandicap | November GA4 installed; separate cumulative unique-user queries, detailed below. |
| GC recovery | November 453 / YTD 16,492; authorized timing exception plus 27 verified earlier cases. |
| NH analysis | Current December 2 profile; October-expiry cohort through November window: NH 623/876 = 71.1187%; indexed 82.1693%; gap 11.0506 points. |
| On-time renewal | November expirations: 10,740/13,232 = 81.1669%; 2,492 not renewed. Older eligibility source authorized and documented. |
| Paid Media | October, not November. October $53,001.75 / 3,343,153 impressions / 186,204 total clicks / 1,797 reported conversions / $29.4946 CPA. YTD $702,869.75 / 98,423,711 impressions / 2,540,426 clicks / 33,440 conversions / $21.0188 CPA. |
| Affiliate | Only unresolved source update. Saved pilot has 54 registrations: RapidTee 10, Flighting 4, Arccos 40, Leaderboard 0. Not verified paid acquisitions. HubSpot is next likely source, not confirmed. |

## Historical snapshots, retention and source exceptions

Retain membership and score-participation snapshots: they capture moment-in-time facts later exports cannot recreate. After the update, remind Evan to back these up to his USGA OneDrive/SharePoint. Do not upload hundreds of unrelated files or start mass archival. No cloud backup has been performed. Do not delete local sources.

Before declaring a snapshot missing, search Downloads, Documents/project raw archives, backups and original CSV/XLSX files, including generic names. Found September golfer detail at `USGA-GC-Dashboard/data/raw/2026-09/Current Month_Golfer Detail.csv`: 807,943 rows, NH/status fields but NO expiration column. September folder’s Three-Months-Prior file contains older June expirations, not September expirations. Folder names/mtime do not establish capture date.

**Recovery:** November 2 baseline may already reflect early-November renewals. Authorized baseline 426 + 27 verified supplements = 453; YTD 16,492. Supplemental cases match membership ID/golfer/club, were Inactive October 13, Active November 2, returned November 1 (13) or November 2 (14), and had October 13 expiry strictly more than 30 days before return. Candidate partition 1,020 = 453 recoveries + 490 within 30 days + 77 unclassified. Do not include conflicting older-only cases. Recovery requires SAME golfer AND club, return/status date in activity month, not a new membership, and strictly >30 calendar days after saved prior expiration. Day 30 excluded; never substitute already renewed expiration.

**NH November window:** June 1 expirations substitute for missing September eligibility source. Identify Active earlier-source golfers with October expirations; classify NH/indexed using September detail; observe renewal during November using December 2 Active-anywhere status. NH 876 = 623 renewed + 253 not renewed. All-band eligibility 19,520. Current profile NH 25,729 / unique Active GC 554,421. Three older cohorts preserved; new cohort `comparable=false`, sourceException, hollow marker, not connected as a comparable trend. Earlier expiry changes can alter eligibility; do not classify past NH from current Index.

**On-time November:** Same authorized June source, DIFFERENT established population/window: distinct IDs with November expiration regardless of source row status; renewed if Active anywhere December 2. Eligible 13,232 / renewed 10,740. Do not force agreement with NH’s October-expiry/Active-classified cohort. `renewalComparable=false`, June-used/September-expected metadata and notes; prior months unchanged.

These are report-specific user approvals, NOT permanent authorization for arbitrary future substitutions. Search saved sources first. User requested removing confusing “reconstructed”, “Estimate”, “(EST.)” and “file count” from visible labels; retain limitations in source notes. Label cleanup does not certify exact historical results.

## GA4 definitions and successful retrievals

Sentry GHIN Mobile App property **190687937**. November events: `Permanent_Sentry_Display` 5,323,596; `Sentry_Logo_Display` 24,687,104; `Permanent_Sentry_Click` 15,382; `Sentry_Logo_Click` 67; `session_start` 13,858,788. Event report uses 100% of available data. November Active users 2,254,243. Separate Jan–Nov unique users: 2024 8,744,681 / 2025 8,992,834 / 2026 9,796,998. Never sum monthly users or subtract cumulative uniques to invent a month. Full-year annual users are separate queries; current-year annual display is partial YTD explicitly.

Sentry Jan–Nov event sums: banner 41,250,043 / logo 776,886,214 / banner clicks 257,642 / logo clicks 1,630 / sessions 184,623,518. CTR = period clicks / period impressions, not average monthly rates. Logo CTR needs suitable precision/axis to avoid all 0.00% bars. December 2024/2025 click spikes remain unverified as real clicks versus duplicate firing; do not claim resolved without event-level evidence.

getahandicap property **331309674**, saved `Get a Handicap - Overview_Eb`, saved Get a Handicap segment, closed seven-step funnel. November steps 34,816 / 15,457 / 7,947 / 5,243 / 4,694 / 4,572 / 3,779, 100% data. Independent cumulative completed Jan–Nov 112,880 (6.9% sampling); rolling Dec 2025–Nov 2026 116,426 (6.6%). Monthly/channel users overlap; never sum into unique cumulative users.

Exact-hostname `getahandicap.usga.org` November traffic: sessions 125,457; exact `/` homepage 39,596 sessions / 39,208 engaged; `/payment` 9,422 / 9,279; `/aga-search` 27,196; `/profile-lookup` 12,939. Weighted bounce = 1 − engaged/sessions. Preserve October engagement reporting break. Raw URLs/query strings stay private; publish aggregates only.

## Marketing and unresolved affiliate sourcing

October workbook `Project Accelerate Monthlies - October 2026.xlsx`, `October Accelerate Report` B11:L32, exactly agrees with `gupta_export_handicapping_october2026.csv` for all six channels and totals. Gupta is a corroborating ad-channel report. Link clicks 166,218 differ from total clicks 186,204. Inconsistent workbook subtotal CPC formulas are not used; recompute ratios from underlying totals. Reported advertising conversions are not verified memberships, unique golfers or incremental growth.

Preserved January–September approved dashboard history. Workbook revises July/August/September; those historical restatements were not applied. Existing YTD channel differences remain 7 conversions and 270 impressions above reported blend; retain notes, do not silently force agreement. October Facebook/Instagram placements do not identify influencer status. Keep earlier influencer view through September explicitly; do not invent allocation. Paid-media coverage is Jan–October even with November membership data. Both runtime JSON copies synchronized. Affiliate unchanged.

Affiliate schema discovery found `promotional_code_transactions` and `transactions` with membership/status/amount/join-page links, but NO confirmed affiliate attribution. Evan said this is not the source and suggested HubSpot. Discovery query 02 was prepared but NOT executed; stop further promo-code exploration by default. Need HubSpot partner/referral source, registration or purchase date and stable GHIN/membership identifier; verify against actual membership/payment records before reporting paid conversions. No HubSpot export/access or new affiliate number established.

## Other decisions to preserve

- NEW NEW GHIN creation is different from GC club membership creation. National acquisition deduplicates GHIN after filters, all statuses, preserving approved 2020 adjustments and zero GC acquisition in 2020–2021.
- Public/Private/Unknown filter covers 2021–2026; 2020 remains All Access only. All Access counts each GHIN once. A golfer can qualify under both Public and Private from source affiliations. Unknown stays Unknown; researched classifications were not applied. Footer contains source/overlap caveat. Current affiliation does not prove historical acquisition channel.
- GC acquisition narrative is annual public acquisition shifting between non-GC and GC, NOT transfers of the same individuals. Sum annual GC adds for cumulative statements; do not call 2026’s 138,419 the total since 2021. Compare cumulative non-GC shortfall against repeated annual baseline when requested. Observed offset does not prove individual diversion or causal incremental growth.
- Campaign Oct 1–Nov 23 is the requested reporting window, not independently verified launch timing. Actual starts, candidate signup events and verified paid memberships are different measures. Keep chat-only analyses out of dashboard unless requested.
- Sentry UI: tab name Sentry Sponsorship; no redundant App Performance heading or duplicate KPI strip. Individual tiles have banner/logo selectors, YTD/Annual Totals/Monthly, named months and Show data. Bar-level YoY labels, not top duplicate badges; green improvement/red decline. Monthly table columns Month/2024/2025/2026; missing months dash, not zero. Point rollovers, consistent title fonts and right padding on dropdown arrows. Old Q2 reference panel removed.
- GC navigation: URL `acquisition` subtab takes priority over localStorage; removed forced Totals resets from lifecycle. Test Totals/Mix/Attribution and return navigation. Helpers may differ from embedded code: assert the old block before replacement, preserve embedded-only work.

## Repeatable validation and local review

1. Read current runbook, shared contract, metric definitions and ledger. Set actual execution date and completed activity window; search existing sources before new queries.
2. Validate raw bytes, hashes, envelope manifests, unique IDs, coverage, scope, missing mappings and diagnostic join multiplication. Use direct course/club IDs; no fuzzy name joins inflating counts.
3. Update national processed JSON AND matching embedded payload/helper. GC root `data/` and `lifecycle/data/` load separately; synchronize appropriate assets. Do not overwrite unrelated metrics/history.
4. Replace target month partitions. Independently deduplicate unique golfers for period/AGA/all-range; never sum daily or association unique counts into national counts. Compute rates from matching counts/populations; unsupported denominator stays missing.
5. Check affected modes, filters, tables, source labels, dates and iframe routes in actual browser. Syntax-check real embedded JS. Legacy mock `npm test` is not certification of installed dashboard data.
6. Preview maintained repo with `python3 scripts/serve_local_review.py`, `http://127.0.0.1:8767/review.html`. Large inline JS externalizes to `/tmp/usga-unified-review/review-code.js`; rebuild after main HTML edits. Restart preview server if required; verify correct checkout is served.
7. Remaining source update: Affiliate via HubSpot investigation. NGF cadence lag is normal; October is latest supplied Paid Media. Remind backup of membership and score-participation snapshots. Publish only on explicit target authorization and verify deployment separately.

## Dated scripts and evidence index

Paths below are in the legacy workspace unless marked maintained. Adapt dates/paths before reuse; these are not an automated coordinator. Fixed counts are audit assertions for this run, not next month’s inputs.

| Area | Reusable script/evidence |
|---|---|
| Scores/Trials | `output/november_scores_trials/`; `scripts/install_november_scores_trials.py`; `scripts/check_november_scores_trials.cjs`; `scripts/import_trials_november_2026.py` |
| Membership/GC | `scripts/install_gc_refresh_2026_12_02.py`; `output/gc_refresh_2026_12_02/`; `reports/gc-refresh-2026-12-02.json`; December 1 national source and December 2 GC source |
| GPS | `scripts/import_gps_refresh_2026_12_02.py`; private `data/raw/ghin/2026-12-02/` |
| Sentry | Private `data/raw/ga4_app_2026-12-02/`; maintained `data/processed/ghin_app.json` |
| getahandicap | Private `data/raw/ga4/2026-12-02/`; `scripts/check_gah_november_2026.cjs`; maintained `data/processed/getahandicap_refresh_2026-12-02.json` |
| Recovery | `output/gc_refresh_2026_12_02/run_recovery_supplemented.py`; `scripts/install_recovery_453_2026_12_02.py`; private earlier-snapshot evidence `reports/recovery_earlier_snapshots_2026-12-02/` |
| NH | `scripts/build_nh_november_2026.py`; `scripts/install_nh_november_2026.py`; `reports/nh_november_2026.json` |
| On-time | `scripts/build_otr_november_2026.py`; `scripts/install_otr_november_2026.py`; `reports/otr_november_2026.json` |
| Offseason | `scripts/match_offseason_memberships_2026_12_02.py`; `scripts/build_offseason_november_2026.py`; `scripts/install_offseason_november_2026.py`; `scripts/check_offseason_november_2026.py`; `reports/offseason_refresh_2026-12-02.json` |
| Challenges | `scripts/import_challenges_refresh_2026_12_02.py`; `scripts/install_challenges_2026_12_02.py`; `scripts/check_challenges_2026_12_02.cjs`; `reports/challenges_refresh_2026-12-02.json` |
| Paid Media | `scripts/build_paid_media_october_2026.py`; `scripts/install_paid_media_october_2026.py`; `reports/paid_media_october_2026.json`; private `data/raw/marketing/2026-12-02/`. Builder currently needs `/tmp/paid-workbook.json`; regenerate by read-only extraction of archived workbook before reuse. |
| Affiliate | Private `data/raw/affiliate/2026-12-02/affiliate_schema_discovery.csv`; query01 returned, query02 prepared/unexecuted and deprioritized for HubSpot |
| NGF | Private `data/raw/ngf/2026-12-02/2026-10.pdf`; maintained `scripts/check_scores_rounds.cjs`. United States row page 2 is +3.1%, not Public Access +3.4%. |

Offseason raw audit: 111,991 unique November score IDs; 2,381 deleted/penalty exclusions; 109,610 eligible before AGA scope. Challenges raw audit: 2,230 envelope rows; 1,160 challenge records; 1,068 lookup rows; 53 identical primary-ID/name diagnostic duplicates collapsed; excluded 145 deleted / 19 unverified AGA / 1 identified test. Existing test IDs 129/933 retained.

No source deletion, cloud archival, commit, push or deployment is part of this notes update. Dated installers can overwrite intervening edits: adapt and diff before rerunning. Legacy processing dependencies remain until portable migration is tested.

## Final local review

December2 review completed; see [review evidence and qualifications](LOCAL_REVIEW_2026-12-02.md). Fixed misleading Offseason +0% placeholders to unavailable dashes. Current-data checks and20secondaryroute smoke review passed; obsolete historical invariance tests are distinguished in that report. Local only, not published.

## Monthly conversion timing tile — December 2 addition

Full-width Monthly Conversion Timing tile now sits immediately below All Conversions by Days in Trial in GC Acquisition attribution. Backfill June2024–November2026 has30months/150buckets/204,415records and exactly matches all5cumulativebucketcounts. Source archived privately at data/raw/ghin/2026-12-02/trial_conversion_timing_monthly_2024-06_through_2026-11.csv; query sql/ghin/28_monthly_conversion_timing_june2024_november2026.sql. Both GC runtime ghin_trials.json copies now have monthlyConversionTiming; loader populates TRIAL_MONTHLY_TIMING_DATA. Preserve history and replace/add the next month using existing06 monthly timing export: no repeat full-history query needed. Key by conversion month/order, denominator valid timing records, preserve exceptions. Shares/counts toggle, yearfilter, bucket visibility, point tooltips and Showdata table checked. Renderer helper scripts/gc_monthly_conversion_timing_view.js is embedded in both GC HTML runtimes and must stay synchronized. New tile overrides inherited fixed430px cardheight to avoid clipping. Current cumulativechart unchanged; no publication.

December2 timing-tile UI refinement: key below chart now has two selectable rows, bucket and year. Multiple years overlay on January–December; default Beyond1month with all2024–2026 years selected. Bucket color + year line style identify series. Missing months omitted, never zero. Year dropdown removed; counts/share toggle and collapsed methodology retained. Three-year/30-point default, all15series/150points and emptyselection checks passed; browser multi-year selection verified.

December2 superseding timing UI decision: user requested undo of multi-year overlay. Restored single Year dropdown (All years = continuous June2024–November2026 timeline; individual year filters), five bucket colors/toggles below plot, counts/share switch and collapsed data/methodology. Removed year key row and dashed-year overlays.

December2 final timing display: duplicated full-width tile in national GHIN > GHIN Trials below cumulative timing. Both national GHIN_LIVE_DATA.monthlyConversionTiming and GC ghin_trials.json.monthlyConversionTiming use identical30monthly records. Update both from the same validated next-month partition; no independent historical drift. National helper scripts/ghin_monthly_conversion_timing_view.js is embedded before ghin_live_view.js; GC helper scripts/gc_monthly_conversion_timing_view.js is embedded in both GC HTMLs. Keep behavior/colors synchronized. Defaults All years, FirstDay orange#d56a30 and Beyond1month darkblue#173d66 selected; NextDay blue#3985b2, FirstWeek teal#168b80, FirstMonth magenta#b33b84. Large32x6swatches/bold15pxlabels belowplot, note(toggle groups on/off), methodology collapsed in Showdata. No multi-year overlays. Verified national browser placement and payload equality; local only.

## Authorized publication preparation — December 2

Evan explicitly requested push to personal GitHub dev and unified Azure repo. GitHub100MiB individual-file limit required moving unchanged MEMBERSHIP_INTERSECTIONS out of mainHTML to data/processed/membership_intersections.js, loaded synchronously before main script. MainHTML80.47MiB; externalasset20.82MiB; data verified identical to processedJSON. Local preview server allows that exact asset. Preserve external script and load order in future builders/deployment; browser membership and GHIN views verified after split. Packaging only; no source population or counts changed.
