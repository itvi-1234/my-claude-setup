#!/usr/bin/env bash
# Installs this Claude Code setup for the current user:
#   - the plugins listed in plugins.txt
#   - the rules in rules/ (loaded in every project)
#   - the skills in skills/
#   - the helper commands in bin/
# Files that already exist with other content are never overwritten without asking.
# Run it again after "git pull" to pick up changes.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
config="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
bin_dir="$HOME/.local/bin"
skipped=()

# --- find the claude command ------------------------------------------------
claude_bin="$(command -v claude || true)"
if [ -z "$claude_bin" ]; then
  # The VS Code extension ships its own copy; use the newest one.
  claude_bin="$(ls -d "$HOME"/.vscode/extensions/anthropic.claude-code-*/resources/native-binary/claude 2>/dev/null | sort -V | tail -n 1 || true)"
fi

# --- copy a file, asking before replacing different content -----------------
install_file() { # <source> <target>
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] && ! cmp -s "$src" "$dst"; then
    if [ -t 0 ]; then
      read -r -p "  $dst already exists with other content. Replace it? [y/N] " answer
      if [ "$answer" != "y" ] && [ "$answer" != "Y" ]; then
        skipped+=("$dst"); return
      fi
      cp "$dst" "$dst.bak"
      echo "  saved the old file as $dst.bak"
    else
      skipped+=("$dst"); return
    fi
  fi
  cp "$src" "$dst"
}

# --- plugins -------------------------------------------------------------------
echo "Plugins"
if [ -z "$claude_bin" ]; then
  echo "  claude was not found, so no plugin was installed. Install Claude Code and run this again."
else
  grep -vE '^\s*(#|$)' "$here/plugins.txt" | while read -r repo plugin; do
    # The marketplace name is whatever the repo declares in its marketplace.json.
    name="$(curl -fsSL "https://raw.githubusercontent.com/$repo/HEAD/.claude-plugin/marketplace.json" \
      | python3 -c 'import json, sys; print(json.load(sys.stdin)["name"])')"
    echo "  $plugin from $repo (marketplace $name)"
    "$claude_bin" plugin marketplace add "$repo" >/dev/null 2>&1 || true
    "$claude_bin" plugin install "$plugin@$name"
  done
fi

# --- rules -------------------------------------------------------------------
echo "Rules -> $config/rules"
for f in "$here"/rules/*.md; do
  install_file "$f" "$config/rules/$(basename "$f")"
done

# --- skills ------------------------------------------------------------------
echo "Skills -> $config/skills"
for dir in "$here"/skills/*/; do
  name="$(basename "$dir")"
  while read -r f; do
    install_file "$dir/${f#./}" "$config/skills/$name/${f#./}"
  done < <(cd "$dir" && find . -type f)
done

# --- helper commands -----------------------------------------------------------
echo "Commands -> $bin_dir"
for f in "$here"/bin/*; do
  install_file "$f" "$bin_dir/$(basename "$f")"
  chmod +x "$bin_dir/$(basename "$f")"
done
case ":$PATH:" in
  *":$bin_dir:"*) ;;
  *) echo "  $bin_dir is not on your PATH. Add it to use: $(ls "$here/bin" | tr '\n' ' ')" ;;
esac

# --- summary -----------------------------------------------------------------
if [ "${#skipped[@]}" -gt 0 ]; then
  echo "Not replaced (they already exist with other content):"
  printf '  %s\n' "${skipped[@]}"
fi
echo "Done. Start a new Claude Code session to load the rules and skills."
echo "Some plugins add connectors that need your own login: run /mcp in Claude Code to see them."
