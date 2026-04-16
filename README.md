# AI Team Starter Kit

A minimal, vendor-independent scaffold for running a small AI team inside any workspace.

One folder. One orchestrator. Two starter agents. A hiring pipeline for everything else.

---

## What's inside

    ai-team-starter-kit/
    |- README.md                  (this file)
    |- CLAUDE.md                  (operating rules)
    |- AGENTS.md                  (identical to CLAUDE.md -- for non-Claude runtimes)
    |- Team/
    |  |- NEXUS.md                (orchestrator)
    |  |- OWNER.md                (your profile -- fill this in)
    |  `- ROSTER.md               (team table)
    |- agents/
    |  |- SCOUT.md                (HR -- hires new team members)
    |  `- LENS.md                  (skills researcher -- profiles roles)
    |- SOPs/
    |  `- README.md               (write your procedures here)
    |- Owner Inbox/               (completed work lands here)
    |- LICENSE
    `- Team Inbox/                (tasks dropped in here get picked up by NEXUS)

---

## Quickstart

1. **Download and unzip this folder** into the directory where you'll run your AI (your project root, your knowledge base, your work folder -- wherever).
2. **Open `Team/OWNER.md`** and replace the template with your own profile. This is how NEXUS learns about you and your domain.
3. **Open `CLAUDE.md`** and edit the `Domains` section to reflect the kinds of tasks you want this team to handle.
4. **Launch your AI** with this folder as its working directory. Claude Code, Cursor, Copilot Workspace, and any agent runtime that respects the `CLAUDE.md` / `AGENTS.md` convention will load the operating rules automatically.
5. **Talk to NEXUS.** Drop a task in chat or save a file into `Team Inbox/`. He'll route it.

---

## The team (default)

| Name  | Role                                   | File                       |
|-------|----------------------------------------|----------------------------|
| NEXUS | Orchestrator -- dispatches every task  | `Team/NEXUS.md`            |
| SCOUT | HR -- hires new AI team members        | `agents/SCOUT.md`          |
| LENS   | Senior researcher -- profiles roles    | `agents/LENS.md`            |

NEXUS never does the work himself. He reads the request, matches it to the right specialist, and delegates. If no specialist exists for the task, he runs the hiring pipeline.

---

## Hiring pipeline (how the team grows)

When a task lands that nobody on the roster can handle, NEXUS runs two sequential dispatches:

1. **NEXUS -> LENS.** NEXUS briefs LENS on the role that's needed. LENS researches the real-world profession -- the knowledge, tools, methods, markers of excellence -- and returns a skills profile.
2. **NEXUS -> SCOUT.** NEXUS forwards LENS's profile to SCOUT. SCOUT designs the AI persona, writes the agent file into `agents/`, adds the new hire to `Team/ROSTER.md`, and confirms back to NEXUS.
3. **NEXUS puts the new member to work.**

**LENS always runs first.** SCOUT never designs a persona without LENS's profile. This order is the safeguard against generic agents that know everything and can do nothing.

---

## Why this runs on any AI

The core operating file is named **both** `CLAUDE.md` and `AGENTS.md` -- same content, two filenames.

- Some AI assistants look for `CLAUDE.md` at session start. Others look for `AGENTS.md`. The kit ships both so whichever tool you use finds the rules.
- If a new runtime shows up next year with its own convention, add a third filename and move on.
- The agents folder sits at `agents/` at the workspace root so every runtime can see it without vendor-specific path assumptions.

The frame travels. The engine is replaceable.

---

## Customization

Everything in this kit is meant to be edited. Treat the defaults as a skeleton, not a doctrine.

- **Rename NEXUS, SCOUT, or LENS** if you want different character. Update `ROSTER.md` and any file references.
- **Add SOPs** as you build repeatable processes. See `SOPs/README.md`.
- **Add guidelines** (a `Guidelines.md` at the root) for any hard rules the team must follow -- security constraints, compliance requirements, style rules.
- **Add agents** by running the hiring pipeline. Don't hand-write agent files unless you know what you're doing. LENS exists so your roster doesn't drift into generic.

---

## The token economy

Baked into `CLAUDE.md`:

- No preamble. No postamble. No narration.
- Confirmations are one line.
- Agents pass only the minimum context needed -- not the whole conversation.
- NEXUS's summaries are two lines max.

This isn't about frugality. It's about keeping the team sharp. Every token spent on filler is a token not spent on the work.

---

## License

MIT. Fork it, change it, publish your own version.

---

## Attribution

Designed and shared by Jerome Kneip. If you build something interesting on top of it, share it back.
