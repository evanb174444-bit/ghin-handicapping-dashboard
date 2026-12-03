# Local review and publishing

**Current through December 2, 2026:** Start with [the current monthly refresh runbook](MONTHLY_REFRESH_CURRENT.md). It supersedes older period/status statements below. November is installed locally, Paid Media/NGF through October; Affiliate attribution remains unresolved pending HubSpot. No publication. Preserve dated evidence below.

## Local preview

From the USGA checkout run `python3 scripts/serve_local_review.py`, then open http://127.0.0.1:8767/review.html. Restart the server after edits to the main HTML: its externalized review script is regenerated at startup. Original entry point check: `bash scripts/serve_dashboard.sh`, then http://127.0.0.1:8000/. Use HTTP, not file URLs, for fetch-based views.

The preview must be served from this checkout, not an old authoring folder. Keep servers bound to localhost. Do not expose raw directories. The existing `npm test` validates an older mock dataset and does not certify the installed dashboard; do not run the mock generator as a production refresh.

## Acceptance checklist

1. Review the exact diff and intended aggregate source changes. Validate JavaScript/JSON syntax and appropriate metric reconciliations. Do not change dated test expectations without independent source evidence.
2. Open every changed page on desktop and at a narrow width. Verify navigation, selected states, filters, sorting/ranks, chart labels/scales/endpoints, percentage-point formatting, source dates, iframe resizing, data disclosures and footer spacing.
3. For GC changes, check Membership Totals, all three Acquisition views, Retention, Recovery, both Association views and Get a Handicap. Shared-state or national changes require relevant top-level national views too.
4. Confirm unsupported sections stay on their actual source periods and never silently become zero. Keep estimates/provenance even when explanatory UI copy is collapsed or hidden.
5. Confirm the actual deployable artifact resolves all runtime assets independently. Keep SQL, maintenance docs, raw exports, staging databases and private backups out of hosting output by default. Repo content and hosting content need not be identical.

## Authorize the destination

Maintain the unified Azure repository. Evan may explicitly request publication to both that repository and personal GitHub Pages dev; use only authorized destinations. Kai owns hosting, pipeline and DNS; confirm URL, publishing branch, artifact root and access controls with him. Until confirmed, treat any USGA push as potentially live. Do not configure a competing pipeline or assume a PR/develop/main relationship is a safe publication gate.

Local review does not authorize publication. Obtain Evan's explicit request for each new push and its intended changes. Review `git status` and the diff, stage only intended files, commit with a clear message, and push only the authorized branch. No force push/history rewrite is needed. The old GHIN-Dashboard repo and gcdashboard.usga.org must remain unchanged unless separately requested.

## Verify after a push

Record the commit and confirm remote synchronization. If the pipeline deploys it, inspect the actual hosted page, using authenticated access if required. Verify affected values, labels, controls and source coverage. An authentication page or successful repository upload is not deployment verification. If the site is stale, first compare served content/version, then check deployment state and browser caching; do not repeatedly republish blindly.
