# PlainSignal plugin for Cursor

Connects Cursor to PlainSignal's MCP server, `https://mcp.plainsignal.com/mcp`.

| Component | What it adds |
| --- | --- |
| `mcp.json` | The `plainsignal` MCP server, signed in with OAuth |
| `skills/plainsignal/SKILL.md` | Which tool answers which analytics question |
| `rules/use-plainsignal-mcp.mdc` | Routes website analytics questions to the server |

Install **PlainSignal** from the Cursor Marketplace, or import this repository as a team
marketplace. Then open **Cursor Settings → Tools & MCP**, enable `plainsignal`, select **Connect**
and sign in with your PlainSignal account.

[Privacy policy](https://app.plainsignal.com/privacy.html) ·
[Terms of service](https://app.plainsignal.com/tos.html) · [Apache License 2.0](LICENSE)
