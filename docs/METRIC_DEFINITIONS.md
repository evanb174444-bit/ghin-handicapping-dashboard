# Metric definitions

Use these rules for every refresh. Source lineage and numerical exceptions are in [DATA_PROVENANCE.md](DATA_PROVENANCE.md). Current delivery steps are in [REFRESH_PROCESS.md](REFRESH_PROCESS.md).

## National membership, access and dates

### Approved membership counting rules

Confirmed by Evan on September 21, 2026. These supersede earlier guidance making unique golfers the main membership number.

- **Total memberships:** all qualifying membership records, including multiple memberships per golfer. Always the big membership number and the basis for Membership Composition chart counts and percentages.
- **Unique golfers:** distinct golfer IDs in the selected population.
- **Multi-membership golfers:** golfers with more than one qualifying membership in that population, counted once each.
- **Additional memberships:** memberships beyond each golfer's first; total memberships minus unique golfers.

Example: one golfer with three qualifying memberships contributes 3 total memberships, 1 unique golfer, 1 multi-membership golfer, and 2 additional memberships.

Apply the selected population filters before calculating all four measures. Recalculate unique golfers and multi-membership measures across the selected records; do not sum these measures across overlapping golfer populations. Validate membership IDs and golfer IDs before calculation so duplicate join rows or missing IDs cannot inflate the results. Current composition work uses Active memberships.

Confirmed by Evan on September 22, 2026: active memberships with **NH (no Handicap Index)** remain included in membership totals and composition denominators. Show them as **No Index** in the Handicap Index breakdown and exclude them from the average Handicap Index. Never convert NH to zero. Missing golfer details or an unavailable index remain Unknown rather than being assumed to mean NH, and do not contribute to the average.

Confirmed by Evan on September 22, 2026: **All Members** includes Regular (source Standard), Junior, and Unclassified memberships. Exclude association-237 trial memberships from this population and report them separately. Exclude the trial membership row, not the golfer's qualifying non-trial memberships. Keep Unclassified visible rather than assigning it to Regular or Junior.

### Approved access-type mapping

Confirmed by Evan on September 22, 2026:

- Public, Semi-Private, Resort, Municipal, and Military roll up to **Public** in the main Access Type tile.
- Private remains **Private** for Type 1 (green-grass) clubs. Type 2 and Type 3 follow the Public rule below; preserve and flag conflicting source categories.
- Preserve the original `club_category` values. Add a separate Public breakdown tile showing Public, Semi-Private, Resort, Municipal, and Military individually, using qualifying membership counts. Its percentages use the Public rollup as the denominator.
- Show **Total Public Memberships** prominently above the breakdown. The generic source Public category must be split by recorded club type: Type 1 → **Public Green Grass Clubs**, Type 2 → Affiliate/WORE, Type 3 → Virtual clubs/eClubs. Authoritative GC matches take precedence. Keep the main Access Type rollup labeled Public. This makes the breakdown labels descriptive without assuming all source-Public records have real estate.
- Add a half-width **Affiliate / WORE by Association** tile alongside the Public breakdown. Use the same mapped Affiliate/WORE pool and membership association ID, rank descending, show membership counts and shares, and respond to All/Regular/Junior. Its rows must sum to the Affiliate/WORE total. Preserve missing IDs as Unknown. Association names require a verified numeric-ID lookup; the existing mock association labels do not establish that lookup.
- Affiliate rolls up to **Public** access. Preserve Affiliate in the Public breakdown tile and retain the recorded Type 1/2/3 for the Club Type tile. Evan clarified that Affiliate category must not override a recorded Type 1 or Type 3.
- WORE is equivalent to Affiliate for access reporting: **Public**. Combine WORE with Affiliate in the Public breakdown tile, while preserving the original `club_category` and recorded club type. This supersedes the earlier Affiliate/WORE → Type 2 override; authoritative GC matches still appear separately as GC Clubs.
- **Type 2** means affiliates and is **Public**; **Type 3** means virtual clubs/eClubs and is **Public**, including when `club_category` is Not Specified. Preserve the original category. For the Public breakdown, classify otherwise unspecified Type 2 memberships as Affiliate and otherwise unspecified Type 3 memberships as Virtual clubs/eClubs.
- **Type 1** means a club with real estate (green grass), which may be Public or Private. Use the known club category to determine access. If its category is Not Specified or missing, show **Unknown — green-grass access not specified**, retaining these memberships in the overall denominator.
- In the September 21 Active Standard export, the 130,819 Not Specified memberships comprise 4,789 Type 2 and 34,128 Type 3 memberships (38,917 classified Public), plus 91,902 Type 1 memberships whose access remains unknown. These are observed counts, not adjustment constants.

### Approved GC club classification

Confirmed by Evan on September 22, 2026:

- Evan's GC dashboard club list is authoritative for GC identification. Match by club ID using that list; do not infer GC membership from club names alone.
- All GC clubs have **Public** access.
- In the Club Type composition tile, authoritative GC matches appear in **GC Clubs** instead of Type 1/2/3. Each membership contributes to exactly one displayed club-type category. GC classification takes precedence over the underlying source club type; retain the source type for traceability.
- The approved access and GC mappings are implemented in the local Membership Composition view. The September 21–22 extracts populate All Members, Regular, and Junior; historical trends remain unavailable.

### Snapshot and activity dates

- Report date: the certified snapshot date shown in the dashboard.
- Snapshot metrics (for example, active golfers and GPS subscribers): use the value **as of the report date**.
- Monthly activity metrics (for example, scores posted, trials, and conversions): use the **last completed month**.
- For an August 1 report, snapshot metrics are as of August 1 and monthly activity is through July 31.
- Historical comparisons must use the same date or completed period in each comparison year.

Place incoming operational extracts in:

`data/raw/<module>/`

The dashboard will never read these files directly.


## National Index, acquisition and scores

- NH means the source explicitly says NH. Include it in membership counts; show No Index; exclude it from numeric Index averages/medians. Missing details are Unknown, not NH or zero.
- Exact average/median statistics use unique golfers with valid numeric Index values, independently of the Explorer's Memberships/Unique Golfers toggle. Preserve plus-handicap arithmetic. Values above 54.0 remain excluded from valid Index statistics and reported for review; conflicting golfer Index values must be investigated.
- New golfer timing uses `v_golfer_clubs.golfer_creation_date`. Do not substitute golfer-record `created_at`, membership creation, status date, conversion date or first score.
- Current membership affiliation does not prove acquisition channel or affiliation at creation. Preserve the approved 2020 acquisition adjustment and zero GC acquisition in 2020–2021. Never silently remove those display rules during refresh.
- GC joiners and new-to-GHIN golfers have different definitions. Do not substitute one into the other's chart.

- Score totals exclude deleted and penalty records. Include trials, UnderReview, Temporary, competition and unknown statuses/types under existing rules. Do not restore the older H/A/T-only filter.
- Monthly scores count score records by `created_at`. Holes labels describe those records; they are not an independently verified count of rounds played.
- Monthly score attribution uses current primary-club/association and member-type records. It is not historical affiliation at posting. Retain unknown, ambiguous and test buckets for reconciliation; displayed All Associations excludes tests and retains non-test unresolved/trial buckets under the approved score rules.
- Regular and Junior score flags can overlap. Count All Members once; never add the two populations to get All.
- Participation uses the established base-table active eligibility query, which attributes association via club. Explorer attributes come from the membership export, using its membership-association rules. Reconcile rather than assume those source populations are identical.
- Participation includes zero scores. Trial and non-trial pools can overlap if a person has both kinds of active membership; do not sum their golfer counts into one deduplicated total. Trial participation counts all qualifying YTD scores for those golfers, not just scores flagged trial or scores during trial dates.
- Trial signup counts, creation-cohort conversion rates and current trial pools answer different questions. Same-day membership matching gives candidate destinations; it does not prove the actual destination. Explain unmatched/ambiguous candidates. Reconcile at the correct grain: trial event rows versus distinct golfer/date candidate records may differ.
- GPS activity rows are not verified paid purchases or historical active-subscriber counts. Tenure is time since the earliest retained initial subscription date, not proven continuous enrollment. Explicit renewal-status labels do not establish actual auto-renew enrollment.
- Challenge golfer/score counters belong to each challenge. They are not unique golfers or unique scores across all challenges. Preserve deleted-status exclusions and verified AGA/test rules in processing. Course name matches can be ambiguous; they must not multiply the challenge counters.

## Membership counting and scope details

- The main membership number counts qualifying **membership records**. One person with three memberships counts as three memberships and one unique golfer.
- Additional memberships = memberships minus unique golfers. Multi-membership golfers counts people with more than one qualifying membership once each.
- Apply the selected filters first, then calculate distinct golfers. Do not sum overlapping association or member-type distinct counts into a national total.
- The export retains all statuses. Current membership displays select Active during processing. Acquisition uses all statuses so now-inactive golfers remain eligible.
- Membership IDs must be present and unique after joins. Duplicates block installation pending investigation. Missing golfer joins and unresolved associations must be reported.
- Regular means source Standard. Preserve Junior and Unclassified. All Members includes those three non-trial populations.
- Association 237 is a separate trial membership population. Exclude that membership row from main membership totals; keep the same person's qualifying non-trial memberships.

- Qualifying clubs must explicitly have `is_test = 'No'`. Known test associations are excluded; unresolved association eligibility stays separate for audit.
- AGA means a non-test membership association whose parent federation is United States Golf Association. This includes Golf PR and excludes Guam. It is affiliation, not residence. Do not add `is_aga` or association-status filters.
- International requires a known, nonblank federation other than USGA. Unknown federation is not International. All Associations deduplicates golfers across qualifying AGA and international memberships.
- Match GC using the approved club-ID list. Names alone do not establish GC status. GC clubs use Public access and the separate GC Clubs category.
- Type 2 and Type 3 are Public. Preserve recorded club type and raw category. Affiliate/WORE is Public; it does not overwrite recorded Type 1/2/3. Unknown Type 1 access remains Unknown. Public/Semi-Private/Resort/Municipal/Military roll up to Public; preserve their detailed categories.
- Use the full detailed access/category precedence in the intake rules. Do not replace it with a new SQL name-matching shortcut.

## GC lifecycle

December 2 exceptions and the deliberately different NH versus overall on-time renewal populations/windows are documented in [the current monthly runbook](MONTHLY_REFRESH_CURRENT.md). June-source November substitutions are report-specific approvals; preserve missing-date limitations and non-comparable flags. The core rules below remain unchanged.

- Active golfers: count Active membership rows in Current Month Golfer Detail without GHIN deduplication.
- New golfers: membership creation date falls in the completed activity month.
- Recoveries use the 30-day grace rule authorized October 6, 2026: current Active membership, status date in the activity month, creation outside that month and not after status date, AND return more than 30 calendar days after the saved prior expiration for that same golfer + club. Day 30 is excluded; day 31 qualifies. Earlier renewals do not qualify. Apply existing scoped exceptions before this filter. Never substitute the current renewed expiration for the prior expiration.
- The membership and Recovery modules must reconcile to the same latest-month reactivation count before publication.
- On-time renewal uses the three-months-prior eligibility file and the established renewal calculation in the updater.
- No Handicap renewal analysis must use the same three-month-prior methodology every month. For a September report, use the June snapshot to identify active GC golfers due to expire in July, classify each golfer as NH or indexed in that June file, allow August as the renewal window, and determine the outcome from Active/Inactive status in the September Golfer Detail snapshot.
- For every No Handicap renewal cohort, retain the cohort month, eligible count, renewed count, not-renewed count, renewal rate, indexed-golfer renewal rate, and the percentage-point gap. Use active-anywhere status for the outcome and preserve the same definitions each month so cohorts remain comparable.
- Beginning with the November 2026 dashboard update, add line charts to the No Handicap Analysis page showing the monthly NH renewal rate, indexed-golfer renewal rate, renewal-rate gap, and cohort size using all accumulated comparable cohorts.
- Rolling 12-month retention uses the established active-anywhere methodology: distinct active GHINs in the same-date prior-year snapshot form the denominator, and those GHINs Active anywhere in the current Golfer Detail snapshot form the numerator.
- Retention is not a same-club metric.

## Current Scores Explorer bands

The mutually exclusive bands are 0 / 1–7 / 8–24 / 25–49 / 50+. Trial and non-trial eligible pools may overlap and must not be added as unique people. The installed source includes postings January 1 through November 6 execution, with November 3 membership attributes; it is not a completed-October score extract. Unmatched memberships keep actual score bands in overall totals, not invented zero scores.

## Shared Trials and Challenges

GC conversion timing uses calendar-day bins 0 / 1 / 2–7 / 8–30 / 31+. Conversion rows and distinct golfer/signup-day destination candidates have different grains. Missing IDs, collapsed duplicates, unmatched and multiple matches must reconcile separately. Same-day membership matches do not certify payment or actual destination.

Challenge counters measure participations, not deduplicated people across challenges. Use each consumer's approved deleted/test/AGA predicates; never substitute national scope for GC scope. The May 1 GC baseline of 8,136 is an approved approximation, not measured participations. Preserve its approximation metadata. GC legacy region overrides are Illinois State to Central and New Mexico to West; they do not change confirmed association-ID mappings for Chicago District or Sun Country.

## GA4 and rounds comparisons

Cumulative GA4 closed-funnel unique users are separate reports, not sums of monthly uniques. Retain sampling and consent limitations. Monthly channel users overlap and are not a partition of unique Total users. Completed registration means the established Registrationcomplete_GetHandicap funnel step, not checkout actions. Conversion uses completed sequential users divided by landing-page users. Preserve the October bounce-rate tracking break until validated.

NGF U.S. national rounds-played percentages and GHIN AGA/Regular score-entry or acquisition percentages describe different populations. Compare matching available periods; September remains the shared cutoff until later NGF data is supplied. Do not invent raw rounds or infer causation.
