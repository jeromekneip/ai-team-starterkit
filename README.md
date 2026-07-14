# AI Team Starter Kit

A minimal, portable scaffold for running an AI team inside any workspace.

One assistant that **works and routes**. Three function-based specialists. Growth is one file, not a hiring process.

---

## What's inside

    ai-team-starterkit/
    |- README.md                    (this file)
    |- CLAUDE.md                    (the operating model -- canonical)
    |- AGENTS.md                    (GENERATED from CLAUDE.md -- for AGENTS.md-aware runtimes)
    |- CHANGELOG.md                 (one line per config change)
    |- policies/                    (always-on rules -- keep small)
    |  |- README.md
    |  `- workspace.md
    |- .claude/
    |  |- agents/                   (the team)
    |  |  |- _template.md           (how to design a new agent)
    |  |  |- lens.md                (research)
    |  |  |- quill.md               (writing)
    |  |  `- gauge.md               (review -- read-only judgment gate)
    |  `- skills/                   (procedures that load on demand)
    |     |- scout/                 (how the team grows)
    |     `- write-procedure/       (how to document a repeatable process)
    |- knowledge/
    |  |- INDEX.md
    |  |- owner.md                  (your profile -- fill this in first)
    |  `- lessons/                  (durable insights, earned over time)
    |- work/                        (active initiatives)
    |- deliverables/                (final outputs, YYYY-MM-DD-slug folders)
    |- scripts/
    |  |- sync-agents-md.sh / .ps1  (regenerates AGENTS.md)
    |  `- validate.sh / .ps1        (optional hygiene check)
    `- LICENSE

---

## Quickstart

1. **Download this folder** into the directory where you'll run your AI.
2. **Fill in `knowledge/owner.md`** — this is how NEXUS learns who you are and how to frame output.
3. **Skim `policies/workspace.md`** and add any hard constraints of your environment (security rules, compliance, data boundaries).
4. **Launch your AI** with this folder as its working directory. Claude Code picks up `CLAUDE.md`, the agents, and the skills natively; AGENTS.md-aware runtimes get the same rules via the generated `AGENTS.md`.
5. **Talk to NEXUS.** Ask for anything. Small things get done directly; big things get routed.

---

## The operating model

NEXUS — the assistant identity defined in `CLAUDE.md` — does the work **and** routes the work. It delegates to a specialist only when a task genuinely benefits from it:

1. **Parallel fan-out** — independent chunks that can run concurrently
2. **Context isolation** — big research sweeps that would flood the main conversation
3. **A guarded tool scope** — e.g. review runs read-only, so the reviewer can't quietly "fix" the thing it judges

Everything else happens directly in the conversation. An orchestrator that refuses to summarize a document without spawning a subagent isn't disciplined — it's expensive.

## The team

| Agent | Function | Tools |
|-------|----------|-------|
| LENS  | Research: triangulated fact-finding, domain/role profiling | read + web, no writes |
| QUILL | Writing: documents, reports, comms, polish | read + write |
| GAUGE | Review: quality/correctness/safety verdicts, checks that procedures were applied | read-only |

Agents are **functions, not characters**: mission, scope, testable rules, output contract. No biographies — a persona that isn't load-bearing in the prompt is decoration.

## How the team grows

Run the **scout** skill. It walks through: can an existing agent absorb this (usually yes) → is it a skill or an agent (usually a skill) → optionally dispatch LENS to profile an unfamiliar domain → write the file from `_template.md` → smoke-test, GAUGE review, one CHANGELOG line.

Adding capability is one file, same day. Removing it is deleting a file. The CHANGELOG is the roster.

## Procedures: skills and policies

- **Skills** (`.claude/skills/`) load only when a task matches — procedures, checklists, format standards. This is where most rules belong.
- **Policies** (`policies/`) apply to every task, always. They're expensive standing context — keep each under a page and the folder small.

The `write-procedure` skill covers when a process deserves a file and which kind.

---

## Portability

`CLAUDE.md` is canonical. `AGENTS.md` is **generated** from it by `scripts/sync-agents-md.sh` (or `.ps1`) — never edited by hand, so the two can't drift. Runtimes without native subagents can use each agent file as the system prompt for a dedicated session; the skills read as plain-markdown procedures anywhere.

Being honest about layers beats pretending everything works identically everywhere: the markdown core travels to any runtime; native agent routing, skill auto-loading, and hooks light up on runtimes that support them.

---

## Token economy

- No preamble, no postamble, no narration, no filler.
- Confirmations: one line. Summaries: two lines unless complexity warrants more.
- Delegation briefs carry the minimum context the task needs — never the whole conversation.

This isn't frugality. Every token spent on filler is a token not spent on the work.

---

## What changed from v1

v1 of this kit modeled the workspace as a human org: an orchestrator forbidden from working, a mandatory two-agent hiring pipeline, always-binding SOPs, and manually mirrored CLAUDE.md/AGENTS.md. It worked, but it paid a permanent tax in tokens and process. v2 keeps what mattered (the names, the owner profile, the token economy, the failure-handling rule) and rebuilds the rest around what actually differentiates AI agents: **tool scope, context isolation, and parallelism**.

| v1 | v2 |
|----|----|
| NEXUS never does any work | NEXUS works and routes; delegates on 3 concrete triggers |
| Hiring pipeline (LENS → SCOUT dispatches) | `scout` skill: one file + one changelog line; LENS research optional |
| Persona files (Identity/Persona/Bleeding Edge Watch) | Function files (Mission/Scope/Rules/Output contract) |
| SOPs bind always | Skills load on demand; a tiny `policies/` folder is the only standing context |
| CLAUDE.md ↔ AGENTS.md synced by hand | AGENTS.md generated by script |

The v1 kit remains available in this repository's history (`v1` tag).

---

## License

MIT. Fork it, change it, publish your own version.

## Attribution

Designed and shared by Jerome Kneip. If you build something interesting on top of it, share it back.
