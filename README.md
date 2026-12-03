# USGA Unified GHIN Dashboard

Start with [the current monthly refresh runbook](docs/MONTHLY_REFRESH_CURRENT.md), then [the operations handoff](docs/OPERATIONS_HANDOFF.md). It records current source periods, metric definitions, refresh steps, remaining migration gaps and publishing rules. Copilot reads [.github/copilot-instructions.md](.github/copilot-instructions.md); the same handoff applies to any maintainer.

The maintained repository is USGA Azure DevOps `GHIN-Unified-Dashboard`. This is the maintained source; Evan also authorized personal GitHub Pages as a development review destination when explicitly requested. Kai owns pipeline and DNS setup; the live URL and deployment-trigger branch are not yet confirmed. A repository push may publish immediately and requires explicit authorization.

## Preview locally

```sh
python3 scripts/serve_local_review.py
```

Open http://127.0.0.1:8767/review.html. Restart the server after changing the main HTML. For the original entry point use `bash scripts/serve_dashboard.sh` and http://127.0.0.1:8000/.

`index.html` redirects to `Handicapping and GHIN Dashboard.html`. Embedded GC lifecycle and association pages require the files under `gc-dashboard-summary/`. Preserve their relative paths and approved aggregate JSON assets.

## Maintain safely

Read the handoff and applicable methodology, validate inputs and derived totals, update source helpers and embedded HTML together, then check the actual local browser output. Commit and push only the reviewed files when Evan requests it. Verify the actual deployed site after an authorized publication. Keep raw identities, credentials, backups and private staging out of the repository and hosting output.

The existing `npm test` checks a legacy mock dataset, not the installed dashboard. Do not use the mock generator to refresh production metrics. Existing dated importers and browser tests need path, period and dependency review before reuse. Processing scripts have not all been made portable; see [the portability inventory](docs/PORTABILITY_INVENTORY.json).

## Documentation

- [Current operating handoff](docs/OPERATIONS_HANDOFF.md)
- [Shared refresh contract](docs/gc/SHARED_DASHBOARD_REFRESH.md) and [export ledger](docs/gc/SHARED_EXPORT_LEDGER.csv)
- [GC monthly methodology/runbook](docs/gc/MONTHLY_GC_RUNBOOK.md)
- [Step-by-step refresh process](docs/REFRESH_PROCESS.md)
- [Metric definitions](docs/METRIC_DEFINITIONS.md) and [numerical provenance](docs/DATA_PROVENANCE.md)
- [Review and publishing checklist](docs/REVIEW_AND_PUBLISH.md)

Complete processing migration and deployment verification before retiring any legacy workspace.
