# SOPs

Standard Operating Procedures for the team.

## What belongs here

An SOP documents a repeatable process the team needs to get right every time. Good candidates:

- A recurring deliverable with a strict format (weekly report, review document, status update)
- A compliance or safety requirement that must be followed without deviation
- A multi-step workflow that crosses more than one agent
- A process where a mistake is costly to undo

If a procedure only runs once, or the team can get it right from context alone, it does not need an SOP.

## How agents use them

Before starting any task, an agent checks `SOPs/` for a procedure that applies to the work. If a matching SOP exists, the agent follows it as written. SOPs take precedence over ad-hoc judgment for any process they cover.

## File naming

Use descriptive filenames with the `SOP-` prefix:

    SOP-weekly-status-report.md
    SOP-security-incident-triage.md
    SOP-client-handoff.md

Keep one SOP per file. Link related SOPs from within the body when needed.

## Template

    # SOP: [Procedure Name]

    **Primary Agent:** [who runs this]
    **Triggered by:** [what condition invokes this SOP]
    **Inputs required:** [what the agent needs before starting]

    ---

    ## Steps

    1. [First step.]
    2. [Second step.]
    3. [...]

    ---

    ## Output / Deliverable

    [What the agent produces and where it lands.]

    ---

    ## Notes

    [Context, edge cases, common failure modes.]
