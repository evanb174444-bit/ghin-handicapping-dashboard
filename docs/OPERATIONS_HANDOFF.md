# Unified dashboard operations handoff

**Current through December 2, 2026:** Start with [the current monthly refresh runbook](MONTHLY_REFRESH_CURRENT.md). It supersedes older period/status statements below. November is installed locally, Paid Media/NGF through October; Affiliate attribution remains unresolved pending HubSpot. No publication. Preserve dated evidence below.

Status reconciled November 24, 2026. This is the starting point for continued maintenance, including work in Copilot. No knowledge of prior chats is required to apply the rules below. This document consolidates operating decisions; the linked methodology records retain the complete dated calculations and exceptions.

## Authority and current state

The maintained repository is [USGA GHIN-Unified-Dashboard](https://dev.azure.com/usga/USGA-GHIN/_git/GHIN-Unified-Dashboard). All future approved updates go here. Evan designated personal GitHub Pages as a development review destination; update only on explicit authorization. See the current monthly runbook for production and dev hosting details. Git remains the version-control mechanism used by Azure DevOps.

The reviewed dashboard was imported to USGA main at f7303c72. Local instructions were removed from tracking at 12a3f71; current maintenance wording and portable test imports were pushed at 9ebdb1e. The consolidated instructions were published to USGA main at 6284a24 on November 20. These are confirmed source uploads, not proof of online deployment. Changes made after that publication require a new explicit push request. Kai Fan owns hosting, pipeline and DNS setup. A custom URL, temporary preview URL, access controls and deployment-trigger branch have not been confirmed. Do not assume a main/develop PR is a publication gate. Treat a push as potentially live until Kai confirms the configuration. Do not set up a competing pipeline.

The older `GHIN-Dashboard` Azure repository and `https://gcdashboard.usga.org/` remain separate. Do not replace that live site, redirect its DNS, run its prepared rollback, or change its pipeline as part of this migration. On the old GC system a develop push was confirmed to publish immediately; this does not establish the new system's branch behavior.

## Continuing ownership

One continuing dashboard maintainer owns both national GHIN and GC. Use this USGA checkout and its process guides as the authority; retain legacy calculation workspaces and private source archives until processing portability is complete. Retiring a conversation does not retire those dependencies. Confirmed GC source mappings are golfer ID = GHIN number and inactive_date = membership expiration, with Archived membership and golfer-profile exclusions; the preserved 09_gc_snapshot.sql includes these mappings.

Later user-supplied production/dev URLs are recorded in MONTHLY_REFRESH_CURRENT.md. Deployment branch behavior and the live installation of current local changes must still be verified separately after publishing authorization.

## Start here

1. [REFRESH_PROCESS.md](REFRESH_PROCESS.md): intake, exports, archive, calculation and reconciliation.
2. [METRIC_DEFINITIONS.md](METRIC_DEFINITIONS.md): approved counting/scope/date rules.
3. [gc/MONTHLY_GC_RUNBOOK.md](gc/MONTHLY_GC_RUNBOOK.md): GC calculation sequence and required sources.
4. [REVIEW_AND_PUBLISH.md](REVIEW_AND_PUBLISH.md): local validation, authorization and deployment verification.
5. [DATA_PROVENANCE.md](DATA_PROVENANCE.md): only the historical evidence needed to explain installed figures and exceptions.

Use [SOURCE_DATA_DEPENDENCIES.md](../SOURCE_DATA_DEPENDENCIES.md) for current gaps and ignored LOCAL_ENVIRONMENT.md for private machine locations. No old rollout or publication plan overrides these instructions.

## Repository and rendering map

- `index.html` redirects to `Handicapping and GHIN Dashboard.html`, the actual national dashboard shell with embedded aggregate payloads and JavaScript. No application backend is needed for the current display.
- `scripts/` contains importers, builders, rendering helpers and dated checks. A helper is not necessarily auto-loaded: many are embedded into the HTML by installers.
- `data/processed/` and `config/` hold national aggregate outputs and scope/region definitions.
- `gc-dashboard-summary/associations.html` and `association-acquisition.html` are GC association adapters, with their aggregate data under that directory's `data/`.
- `gc-dashboard-summary/lifecycle/index.html` embeds the GC lifecycle renderer. Its eight required aggregate JSON inputs are in `lifecycle/data/`. Its footer bridge is `../ghin-footer-bridge.js`; retain that relative path.
- `scripts/gc_membership_view.js` is the parent lifecycle/navigation helper embedded in the large HTML; synchronize both on changes. Embedded GC view changes communicate via same-origin postMessage and frames resize via ResizeObserver.
- `assets/`, `scripts/generate_mock_data.js`, `scripts/qa.js` and `npm test` include an older mock application. They do not certify the current production dashboard. Never regenerate production metrics from those mock inputs.
- Raw archives and some GC processing code still reside in legacy local workspaces. Machine paths are in ignored `LOCAL_ENVIRONMENT.md`, not this public handoff.

## Installed section coverage and baseline checks

| Section | Installed source/period | Baseline or limitation |
|---|---|---|
| National membership | November 3 all-status extract | All Associations: 3,968,982 active membership rows; 3,664,334 unique golfers |
| National acquisition | January–October 2026 from November 3 detail | Uses verified golfer_creation_date and national distinct-golfer rules |
| Scores | Completed monthly data through October 31 | Score Explorer postings through November 6 with November 3 membership attributes |
| Offseason | Export received November 16 | Eligible AGA scores October 26–November 16; current primary-club attribution |
| National Trials / GPS / Challenges | November 13 extracts | Monthly activity ends October 31; current pools, outcomes and counters retain observation-date rules |
| GC membership | November 2 snapshot; completed October activity | 550,660 active membership rows; October acquisition 8,332; Jan–October 169,888 |
| GC New Member Mix | November 3 national detail for 2026; older history retained | Jan–October 170,410 distinct joiners, including 137,926 new GHIN, 32,483 existing GHIN, one unknown; October 8,329 |
| GC retention/recovery | November snapshot plus documented historical exceptions | 82.1% reconstructed retention estimate; recovery YTD 16,039 with partial/modelled history |
| GC marketing / affiliate | Through September 2026 | October Marketing report still awaited; no extrapolation or relabeling |
| Get a Handicap | GA4 funnel, traffic and sources through October | Cumulative funnel reports sampled; retain sampling, consent and tracking-break notes |
| NGF rounds comparison | Through September 2026 | Compare only periods shared by both sources; preserve AGA/Regular comparison selection |

GC New Member Totals and New Member Mix use different units and intentionally do not match. Do not force reconciliation by scaling either. Association prior-year reconstructed base is 436,675 membership rows versus the historical headline 438,198; retain the 1,523 difference and reconstruction provenance. The distinct retention denominator is 436,493, with 358,464 retained Active anywhere in scoped GC.

## Metric rules

Use [METRIC_DEFINITIONS.md](METRIC_DEFINITIONS.md) for scopes, periods, grain and classifications. Use [DATA_PROVENANCE.md](DATA_PROVENANCE.md) for the approved numerical exceptions. Do not change methodology while making layout or packaging changes.

## Daily operating workflow

For a source refresh, follow REFRESH_PROCESS.md, then the GC runbook when applicable. For layout/code work, preserve metric data and synchronize renderer helpers with embedded HTML. In either case use REVIEW_AND_PUBLISH.md before proposing release. Capture decisions and numerical lineage in DATA_PROVENANCE.md as changes are approved; keep instructions in the process guides instead of appending competing workflows to a chronology.

## Approved presentation decisions

GC second row: Membership Totals / Acquisition / Retention / Recovery / Associations / getahandicap.usga.org. Acquisition third row: New Member Totals / New Member Mix / New Member Attribution. Keep the domain spelling on the last GC tab. No extra Overview layer.

Membership Totals has no Membership KPIs heading or outer hero box; individual top tiles are white. Lower membership plots have no extra tinted inner box. Driver-chart and footer spacing are tightened. The long Retention Impact explanation is hidden in that card; the underlying estimates and definitions remain in data/methodology records. Association Totals has no redundant page heading or sorting/explanation sentence. Retain actual sorting, filters, table notes, provenance and dates.

Known minor copy issue identified during final local review: the Attribution annual total uses October but its period text is derived from paid-media September coverage. It has not been changed; when addressing it, distinguish October totals from Marketing through September. This is not permission to refresh Marketing without its report.

## Publication and handoff checklist

Prepare and verify local changes first. Review the exact diff and changed files, avoid blanket staging of private material, and obtain Evan's explicit request before committing/pushing the new work. Authorization is destination- and change-specific. Report the resulting commit and remote status. Verify a known live URL in the authenticated browser after publication; a successful push or login page is not deployment verification. Never claim main is safe because another branch is unchanged.

Before calling the migration complete, Kai must confirm deployment URL/branch, access controls, hosting source and artifact path. Future release packaging should contain runtime HTML/JS/CSS and approved aggregates only, not SQL, internal docs or maintenance scripts by default. The current repo contains maintenance material for handoff; repository contents and hosted output need not be identical. Raw archives remain private. Confirm all runtime assets resolve in the deployed artifact before redirecting any old URL.

The display migration is in USGA; processing portability is unfinished. Do not delete legacy workspaces/archives until the dated source paths, latest importers, GC calculation scripts and build chain are ported and parity is established. `LOCAL_ENVIRONMENT.md` and local-only AGENTS.md are intentionally not tracked. No force push or history rewrite is needed.
