#!/usr/bin/env sh
# Optional hygiene check. Read-only; exit 0 clean, exit 1 with findings.
cd "$(dirname "$0")/.."
errors=0
finding() { echo "FINDING: $1"; errors=$((errors + 1)); }

# 1. Root allowlist
for f in *; do
  case "$f" in
    CLAUDE.md|AGENTS.md|CHANGELOG.md|README.md|LICENSE|.gitignore|.claude|.codex|policies|knowledge|work|deliverables|scripts) ;;
    *) finding "unexpected item in workspace root: $f" ;;
  esac
done

# 2. Deliverables naming: YYYY-MM-DD-slug or a project folder listed in policies/workspace.md
if [ -d deliverables ]; then
  for d in deliverables/*; do
    [ -e "$d" ] || continue
    base=$(basename "$d")
    [ "$base" = ".gitkeep" ] && continue
    if ! echo "$base" | grep -Eq '^[0-9]{4}-[0-9]{2}-[0-9]{2}-[a-z0-9-]+$'; then
      grep -q "$base" policies/workspace.md 2>/dev/null || \
        finding "deliverables/$base does not match YYYY-MM-DD-slug and is not an approved project folder"
    fi
  done
fi

# 3. Agent frontmatter: name + description + model required
for f in .claude/agents/*.md; do
  [ -e "$f" ] || continue
  case "$f" in */_template.md) continue ;; esac
  for key in name description model; do
    grep -q "^$key:" "$f" || finding "$f missing frontmatter key: $key"
  done
done

# 4. Skill frontmatter: name + description required
for f in .claude/skills/*/SKILL.md; do
  [ -e "$f" ] || continue
  for key in name description; do
    grep -q "^$key:" "$f" || finding "$f missing frontmatter key: $key"
  done
done

# 5. AGENTS.md freshness (mtime heuristic)
if [ -f AGENTS.md ]; then
  stale=0
  [ CLAUDE.md -nt AGENTS.md ] && stale=1
  for f in .claude/agents/*.md; do [ "$f" -nt AGENTS.md ] && stale=1; done
  [ "$stale" = 1 ] && finding "AGENTS.md is older than its sources -- run scripts/sync-agents-md.sh"
else
  finding "AGENTS.md missing -- run scripts/sync-agents-md.sh"
fi

if [ "$errors" -eq 0 ]; then echo "OK: workspace clean."; exit 0
else echo "$errors finding(s)."; exit 1; fi
