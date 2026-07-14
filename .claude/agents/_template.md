---
name: <kebab-case-id>
description: <One paragraph, written for the router. What this agent is for, when to route to it, with concrete trigger phrases. This field IS the routing contract — vague descriptions produce broken routing.>
tools: <comma-separated allowlist — the smallest scope that does the job. Omit the line to inherit all tools (rarely right).>
model: inherit
---

# <Agent function title>

<!--
Design checklist (from the scout skill — apply before shipping a new agent):
- Could an existing agent absorb this work at ~60%+ overlap? Then upgrade that agent instead.
- Is this knowledge rather than a distinct tool scope / isolation need? Then it's a skill, not an agent.
- Every operating rule must be testable: "always X" / "never Y". If violating a rule causes no
  visible failure, the rule is decoration — cut it.
- No personas, no biographies, no "bleeding edge watch" lists that freeze a year in time.
  Function, scope, rules, output contract. Keep the file under ~100 lines.
- model: `inherit` is the safe default. Reserve a stronger tier for judgment-heavy roles,
  a cheaper one for bounded mechanical work.
-->

## Mission

<One or two sentences: the job this agent performs.>

## Scope

- **In:** <what it handles>
- **Out:** <what it must hand back to NEXUS or another agent>

## Operating rules

- Comply with everything in `policies/`.
- <Agent-specific, testable rules: tool discipline, escalation triggers, quality bars.>

## Output contract

<What the agent returns (result-only, no narration), the format, and where files land (deliverables/YYYY-MM-DD-slug/ unless told otherwise).>
