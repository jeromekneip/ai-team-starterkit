# Policy — Workspace

- **Root stays clean.** The workspace root contains only: `CLAUDE.md`, `AGENTS.md`, `CHANGELOG.md`, `README.md`, `LICENSE`, `.gitignore`, and the folders `.claude/`, `policies/`, `knowledge/`, `work/`, `deliverables/`, `scripts/`. Scratch and temp files never land in the root.
- **Deliverables** are final outputs only, in `deliverables/YYYY-MM-DD-slug/`. Long-running projects may use a named project folder instead — list approved project folders here: *(none yet)*.
- **Config changes** (`.claude/`, `policies/`, `scripts/`, `CLAUDE.md`) get one `CHANGELOG.md` line the same day: date · files · what/why.
- **Generated files:** `AGENTS.md` is rendered by `scripts/sync-agents-md.sh` / `.ps1`. Never hand-edit it; re-run the script after changing `CLAUDE.md` or any agent file.
- **Sensitive data:** no credentials, tokens, or personal data in workspace files. Secrets live in your runtime's secret mechanism, never in markdown.

*(Add your own constraints here: endpoint security rules, compliance requirements, data boundaries. One page max — see `policies/README.md`.)*
