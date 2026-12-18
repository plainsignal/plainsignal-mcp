# PlainSignal extension for Gemini CLI

Connects Gemini CLI to PlainSignal's MCP server, `https://mcp.plainsignal.com/mcp`.

```sh
gemini extensions install https://github.com/plainsignal/plainsignal-mcp
```

Run `/mcp auth plainsignal` and sign in with your PlainSignal account; there is no API key to
paste.

Gemini CLI reads the manifest, [`gemini-extension.json`](../../gemini-extension.json), from the
repository root, and its `contextFileName` points here, at [`GEMINI.md`](GEMINI.md), which is
loaded into every session. Gemini also loads `skills/`, `agents/`, `commands/`, `hooks/` and
`policies/` from the root, so CI fails if one of those folders appears there.

[Privacy policy](https://app.plainsignal.com/privacy.html) ·
[Terms of service](https://app.plainsignal.com/tos.html) · [Apache License 2.0](LICENSE)
