# Local dashboard review — December 2, 2026

Review completed against maintained local preview. No push or publication.

## Passed

- Browser navigation through Summary and all20 secondary routes across Membership, Scores, GHIN and GC. Additional checks of national acquisition access filter and GC Totals/Mix/Attribution routing, plus pilot affiliate labeling.
- Summary visually reviewed: December2 report date, December1 membership snapshot, November score/trial totals, December2 GPS/GC snapshots. No visible clipping in reviewed desktop summary.
- Eight refreshed embedded payloads match processed JSON: acquisition, score counts, NGF, GHIN live, Challenges, GC joiners, Offseason and GHIN app.
- GC membership_monthly, recovery_analysis and marketing_analysis root/lifecycle JSON copies agree.
- Current Trials nine chart modes and retained history, all12 score populations/demographic partitions, both participation populations and five posting bands.
- GPS12 modes/current subscriber reconciliation/history preservation; Sentry30 modes/equalYTDwindows/separate cumulative users; getahandicap November funnel/traffic/cumulative windows; NGF92 monthly/YTD values.
- Challenges84 monthly values/12 modes/tables/snapshot totals. Acquisition access7,776 current-data combinations and modes. Current syntax checks passed.
- November recovery453/YTD16,492, renewals81.2%, NH71.1% render with retained source limitations; October PaidMedia renders Jan–October33,440 conversions/$702,869.75 rounded by UI.

## Fixed during review

Offseason previously displayed +0% and an up arrow while explicitly saying previous-month data unavailable. Replaced with dash and accessible unavailable label in helper and embedded renderer; verified actual local output. No data changed. Normalized changed ledger line endings and trailing blank line.

## Remaining qualifications

Affiliate attribution unresolved. Existing54 pilot registrations unchanged, not verified paid acquisitions. PaidMedia/NGF use October, latest supplied/normal source cadence. PaidMedia earlier source revisions and existing7conversion/270impression channel discrepancies remain documented. Renewal/recovery substitutions remain non-comparable/timing-limited. Offseason share stays missing without verified same-scope denominator. No claim that event counts verify payment or causal marketing impact.

Some older test scripts are date-specific: acquisition access baseline asserts no data change versus OctoberHEAD; Trials-only test asserts GPS unchanged before its separately authorized refresh. Those invariance assertions are obsolete after November refresh. Current parts were checked separately using temporary review copies, preserving original dated tests; full original baseline tests are not reported passed. Older browser scripts require an unavailable Playwright dependency; their browser inspection was performed through the supported computer-use browser instead. No package installation or mock-data generation performed. Review is a desktop and data smoke review, not an exhaustive test of every historical filter selection or mobile breakpoint.

No publishing authorization is implied. Private UI capture retained only in /tmp; no names/individual raw records added to review report. Snapshot cloud backup remains user action.
