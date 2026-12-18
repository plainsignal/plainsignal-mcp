#!/usr/bin/env bash
# Checks that every listing points at the same server, that the plugins carry
# the same skill and licence, and that each manifest is valid JSON with the
# fields its client needs. Run from the repository root.
set -euo pipefail

fail=0
err() { echo "error: $*" >&2; fail=1; }

url="https://mcp.plainsignal.com/mcp"

json=(
  server.json
  gemini-extension.json
  .claude-plugin/marketplace.json
  .cursor-plugin/marketplace.json
  .agents/plugins/marketplace.json
  plugin/claude/.claude-plugin/plugin.json
  plugin/codex/plugin.json
  plugin/codex/mcp.json
  plugin/cursor/.cursor-plugin/plugin.json
  plugin/cursor/mcp.json
)
for f in "${json[@]}"; do
  jq empty "$f" 2>/dev/null || err "$f is not valid JSON"
done
[ "$fail" = 0 ] || exit 1

# Every listing connects to the one server.
expect() { # file, jq path
  local got
  got="$(jq -r "$2" "$1")"
  [ "$got" = "$url" ] || err "$1 $2 is '$got', want $url"
}
expect server.json '.remotes[0].url'
expect gemini-extension.json '.mcpServers.plainsignal.httpUrl'
expect plugin/claude/.claude-plugin/plugin.json '.mcpServers.plainsignal.url'
expect plugin/codex/mcp.json '.mcpServers.plainsignal.url'
expect plugin/cursor/mcp.json '.mcpServers.plainsignal.url'
[ "$(jq -r '.remotes | length' server.json)" = 1 ] || err "server.json should list one remote"

# Each marketplace lists the plugin directory that exists.
for pair in \
  ".claude-plugin/marketplace.json:.plugins[0].source" \
  ".cursor-plugin/marketplace.json:.plugins[0].source" \
  ".agents/plugins/marketplace.json:.plugins[0].source.path"; do
  f="${pair%%:*}"
  dir="$(jq -r "${pair#*:}" "$f")"
  [ -d "$dir" ] || err "$f lists $dir, which does not exist"
done

# The plugin files each manifest names exist.
for f in plugin/cursor/assets/logo.png plugin/codex/assets/icon.png plugin/gemini/GEMINI.md; do
  [ -f "$f" ] || err "$f is missing"
done
[ "$(jq -r .contextFileName gemini-extension.json)" = plugin/gemini/GEMINI.md ] ||
  err "gemini-extension.json contextFileName should be plugin/gemini/GEMINI.md"

# Every plugin has the same name, and declares Apache-2.0.
for f in plugin/claude/.claude-plugin/plugin.json plugin/codex/plugin.json \
  plugin/cursor/.cursor-plugin/plugin.json gemini-extension.json; do
  [ "$(jq -r .name "$f")" = plainsignal ] || err "$f name should be plainsignal"
  [ "$f" = gemini-extension.json ] || [ "$(jq -r .license "$f")" = Apache-2.0 ] ||
    err "$f license should be Apache-2.0"
done

# The Claude, Codex and Cursor plugins carry one skill, and every plugin the licence.
for d in codex cursor; do
  cmp -s plugin/claude/skills/plainsignal/SKILL.md "plugin/$d/skills/plainsignal/SKILL.md" ||
    err "plugin/$d/skills/plainsignal/SKILL.md differs from plugin/claude's"
done
for d in claude codex cursor gemini; do
  cmp -s LICENSE "plugin/$d/LICENSE" || err "plugin/$d/LICENSE differs from LICENSE"
done
grep -q '^name: plainsignal$' plugin/claude/skills/plainsignal/SKILL.md ||
  err "SKILL.md frontmatter should name the skill plainsignal"

# Gemini loads these folders from an extension's root, which is this repository's root.
for d in skills agents commands hooks policies; do
  [ ! -e "$d" ] || err "$d/ at the root would be loaded into the Gemini extension"
done

# The project is credited to PlainSignal only, never to a legal entity.
if grep -rIniE 'contextual|\binc\b\.?|\bllc\b|\bgmbh\b' --exclude-dir=.git --exclude=check.sh .; then
  err "the lines above name a company; credit PlainSignal instead"
fi

# The registry limits the description to 100 characters.
len="$(jq -r '.description | length' server.json)"
[ "$len" -le 100 ] || err "server.json description is $len characters, the limit is 100"

exit "$fail"
