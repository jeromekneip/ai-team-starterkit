# Policies

Always-on rules. Everything in this folder applies to **every task, every agent, every session** — no matching, no triggers.

That makes policies expensive: each one is context the team carries forever. Keep each policy under one page, and keep this folder small (2–4 files is healthy). Anything that only matters for *some* tasks belongs in `.claude/skills/` instead — see the `write-procedure` skill.

Good policy material: security constraints, workspace boundaries, compliance requirements, change-control rules. The kit ships one example: `workspace.md`.

**Claude Code users (optional):** to inject policies automatically at session start, add a SessionStart hook to `.claude/settings.json`:

```json
{
  "hooks": {
    "SessionStart": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "printf '\n=== WORKSPACE POLICIES (binding) ===\n'; cat policies/*.md; printf '\n=== END POLICIES ===\n'"
          }
        ]
      }
    ]
  }
}
```

Other runtimes: `CLAUDE.md`/`AGENTS.md` rule 1 already instructs the assistant to read this folder at session start.
