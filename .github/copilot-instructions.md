# Dashboard project instructions

Read `docs/MONTHLY_REFRESH_CURRENT.md` and `docs/OPERATIONS_HANDOFF.md` before edits or refreshes, then the applicable source and methodology documents linked there. Use docs/REFRESH_PROCESS.md for execution, docs/METRIC_DEFINITIONS.md for rules, docs/DATA_PROVENANCE.md for numerical history, and docs/REVIEW_AND_PUBLISH.md for release steps. Preserve approved historical exceptions.

- Use the USGA `GHIN-Unified-Dashboard` checkout as the maintained source. Evan designated personal GitHub Pages as a dev review destination; publish only to explicitly authorized targets.
- Prepare changes locally and verify the actual dashboard in a local browser. Push only when Evan explicitly requests it for those changes. Existing approval does not apply to later work.
- Kai owns the new deployment pipeline and DNS. User-supplied live/dev URLs are recorded in the current monthly runbook; triggering branch behavior still needs independent verification. Treat a USGA push as potentially live; verify the actual deployed page after any authorized publication. Never change the old GC host or execute a rollback without explicit authorization.
- Keep private raw exports, golfer identities, birthdates, credentials, staging databases and backups out of version control and hosted artifacts. Publish only approved aggregates. Do not include local instruction files.
- Evan runs read-only SQL in DBeaver. Prepared SQL is not a delivered dataset. No live database executor or complete unattended shared refresh runner has been established.
- Keep source snapshot dates separate from completed-month activity. Missing data is unavailable, never zero. Preserve each consumer's units, scopes and historical exceptions.
- Paid Media is installed locally through October. Affiliate attribution remains unresolved; HubSpot is the next likely source. NGF October is current on its normal one-month lag.
- Update native rendering helpers and their embedded HTML together. Do not overwrite approved work with stale builders or legacy mock generators. Audit hard-coded paths, periods and assertions before running dated scripts.
- Use `LOCAL_ENVIRONMENT.md` when present for private machine locations; otherwise obtain needed raw-source locations from Evan. Follow his preference for slow, one-step-at-a-time instructions when guiding repository or deployment actions.
