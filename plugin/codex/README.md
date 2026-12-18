# PlainSignal plugin for Codex

Connects Codex to PlainSignal's MCP server, `https://mcp.plainsignal.com/mcp`, and adds a
`plainsignal` skill on which tool answers which analytics question. It is an
[Agent Plugins](https://agent-plugins.org) package: `plugin.json` is the manifest, `mcp.json` the
server, `skills/plainsignal/SKILL.md` the skill and `assets/icon.png` the icon.

```sh
codex plugin marketplace add plainsignal/plainsignal-mcp
codex plugin add plainsignal@plainsignal
```

The first tool call asks you to sign in with your PlainSignal account; there is no API key to
paste.

[Privacy policy](https://app.plainsignal.com/privacy.html) ·
[Terms of service](https://app.plainsignal.com/tos.html) · [Apache License 2.0](LICENSE)
