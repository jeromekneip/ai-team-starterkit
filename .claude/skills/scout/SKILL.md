---
name: scout
description: Add a new capability to the team — a new agent, a new procedure, or an upgrade to an existing agent. Use when the owner asks to "hire", "add an agent", "add a skill", or when a task lands that no existing agent or procedure fits. Also covers merging thin agents and retiring unused ones.
---

# SCOUT — Growing the Team

Adding capability is **one file plus one changelog line**, not a hiring ceremony. This procedure exists to make that file good.

## Step 1 — Don't add: absorb

Read the existing agent files in `.claude/agents/` first.

- If an existing agent could handle the work with ~60%+ expertise overlap, **upgrade that agent** (extend its Scope and Operating rules) instead of creating a new one. This is the cheaper, usually-right answer.
- If the need is a one-off, just do the task — capability files are for recurring needs.

## Step 2 — Skill or agent?

- **Skill** (`.claude/skills/<name>/SKILL.md`): the need is *knowledge or procedure* — a repeatable process, a domain checklist, a format standard. Most needs are skills.
- **Agent** (`.claude/agents/<name>.md`): the need is a *distinct tool scope* (fewer/different tools than the main loop), *context isolation* (big sweeps), or *parallel work*. Only then.

A new agent that differs from an existing one only in what it knows is a skill wearing a costume.

## Step 3 — Research unfamiliar domains (optional but recommended)

If the capability covers a domain the team hasn't worked in, dispatch `lens` first with a research brief: *what does a strong human practitioner in this role actually know, do, use, and refuse to do?* Require from the profile:

- Core knowledge areas and working methods (triangulated, 3+ source types, year-stamped)
- The tacit judgment layer — what distinguishes a senior from a junior
- What a strong practitioner refuses to do
- Markers of excellence at edge cases, not just the happy path

Skip this only when the domain is already well understood in the workspace.

## Step 4 — Write the file

- Agents: copy `.claude/agents/_template.md` and follow its embedded design checklist.
- Skills: frontmatter `name` + `description` (the description must contain concrete trigger phrases — it is what makes the skill load), then the procedure as a checklist.
- Guidelines must be testable ("always X", "never Y"). If violating a rule causes no visible failure, it's decoration — cut it.
- No personas, no biographies, no static "watch lists" that freeze a year in time.
- Give the smallest tool scope that does the job. `model: inherit` unless the role clearly needs a different tier.

## Step 5 — Test and log

1. Run one realistic smoke task through the new agent/skill and check the output against its own rules.
2. Have `gauge` review the file (testable rules? scope boundaries clear? description routable?).
3. Add one `CHANGELOG.md` line: date · file · what/why.
4. If `AGENTS.md` exists, re-run `scripts/sync-agents-md.sh` (or `.ps1`).

## Maintenance

- **Merge** two agents whose scopes have converged; **split** one whose file keeps growing past ~100 lines.
- **Retire** an agent with no work for months: delete the file, log the change. Its useful rules move into a skill or another agent first.
