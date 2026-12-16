#!/usr/bin/env bash
set -euo pipefail

export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/dotfiles/config}"
root="$XDG_CONFIG_HOME/skillshare"
remote="${SKILLSHARE_REMOTE:-ssh://git@ext-gitlab.denglin.com:23/xiaoquan.li/ai-config.git}"
export PATH="$HOME/.local/bin:$PATH"
cd "$HOME"

# Only bootstrap a new machine. Keep the existing checkout and local targets.
if [[ ! -f "$root/config.yaml" ]]; then
  skillshare init --git-root root --remote "$remote" --targets claude,universal \
    --no-copy --no-skill </dev/null
fi
if [[ ! -d "$root/.git" || ! -f "$root/extras/memory/INDEX.md" ]]; then
  echo "Missing ai-config checkout or memory index in $root. Check the remote and Git checkout." >&2
  exit 1
fi

skillshare extras memory init -g
skillshare sync -g

# Memory stays in ai-config. Each client needs the local path in its instructions.
guidance=$(skillshare extras memory instructions -g --update-mode passive)
[[ "$guidance" == *'<!-- skillshare:memory scope=global '* ]] || exit 1
for file in "${CODEX_HOME:-$HOME/.codex}/AGENTS.md" "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/CLAUDE.md"; do
  mkdir -p "$(dirname "$file")"
  if [[ -s "$file" ]] && grep -q 'skillshare:memory' "$file"; then
    existing=$(sed -n '/^<!-- skillshare:memory /,/^<!-- \/skillshare:memory -->/p' "$file")
    if [[ "$existing" != "$guidance" ]]; then
      echo "Different memory guidance in $file. Review with: skillshare extras memory instructions -g" >&2
      exit 1
    fi
    continue
  fi
  if [[ -s "$file" ]]; then printf '\n\n' >> "$file"; fi
  printf '%s\n' "$guidance" >> "$file"
  echo "Added shared memory guidance to $file"
done
