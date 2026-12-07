#!/bin/bash
set -Eeuo pipefail

source "${DEVTOOLS_ROOT:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}/lib/common.sh"

SKILLS_REPO="git@github.com:IrishWhiskey/skills.git"
SKILLS_DIR="$HOME/.agents/skills"
CLAUDE_SKILLS_DIR="$HOME/.claude/skills"

# --- Clone the skills repo (other agents read ~/.agents/skills directly) ---
if [[ -d "$SKILLS_DIR/.git" ]]; then
    log_ok "Skills repo already at $SKILLS_DIR"
elif [[ -e "$SKILLS_DIR" ]]; then
    die "$SKILLS_DIR exists but is not a git repo; move it aside and rerun"
else
    mkdir -p "$(dirname "$SKILLS_DIR")"
    git clone -q "$SKILLS_REPO" "$SKILLS_DIR"
    log_ok "Cloned skills into $SKILLS_DIR"
fi

# --- Link each skill into Claude Code's skills folder ---
mkdir -p "$CLAUDE_SKILLS_DIR"
for dir in "$SKILLS_DIR"/*/; do
    [[ -f "$dir/SKILL.md" ]] || continue
    name="$(basename "$dir")"
    link="$CLAUDE_SKILLS_DIR/$name"
    if [[ -L "$link" ]]; then
        continue
    elif [[ -e "$link" ]]; then
        log_warn "Skipping $name: a real folder already exists at $link"
    else
        ln -s "../../.agents/skills/$name" "$link"
        log_ok "Linked $name"
    fi
done

log_ok "agents setup complete"
