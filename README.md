# PlainSignal MCP

Ask your AI assistant how your website is doing. PlainSignal's MCP server answers from your
[PlainSignal](https://plainsignal.com) analytics: visitors, page views, bounce rate and visit
duration, the top pages, referrers, campaigns, devices and countries, e-commerce sales, the
checkout funnel and bot traffic. It can also show your usage, add a website and export a month of
raw events.

```text
https://mcp.plainsignal.com/mcp
```

It is a hosted, remote server (Streamable HTTP). There is nothing to install or run, and no API
key to paste: the first request answers 401, your client discovers the OAuth endpoints, registers
itself, and you sign in with your PlainSignal account. The server sees only the websites your
account can see.

This repository holds the plugins and listings that point clients at that server. It is listed
on the [official MCP Registry](https://registry.modelcontextprotocol.io) as
`io.github.plainsignal/plainsignal`.

## Connect

### Claude Code

Install the plugin, which adds the server and a `plainsignal` skill:

```text
/plugin marketplace add plainsignal/plainsignal-mcp
/plugin install plainsignal@plainsignal
```

Or add only the server:

```sh
claude mcp add --transport http plainsignal https://mcp.plainsignal.com/mcp
```

Then run `/mcp` and sign in.

### Claude and Claude Desktop

**Settings → Connectors → Add custom connector**, with the URL
`https://mcp.plainsignal.com/mcp`.

### Codex

```sh
codex plugin marketplace add plainsignal/plainsignal-mcp
codex plugin add plainsignal@plainsignal
```

Or add only the server:

```sh
codex mcp add plainsignal --url https://mcp.plainsignal.com/mcp
```

### Cursor

[Add to Cursor](cursor://anysphere.cursor-deeplink/mcp/install?name=plainsignal&config=eyJ1cmwiOiJodHRwczovL21jcC5wbGFpbnNpZ25hbC5jb20vbWNwIn0=),
or import this repository as a team marketplace to get the plugin with its skill and rule. Then
open **Cursor Settings → Tools & MCP** and select **Connect** next to `plainsignal`.

### Gemini CLI

```sh
gemini extensions install https://github.com/plainsignal/plainsignal-mcp
```

Then run `/mcp auth plainsignal` to sign in.

### VS Code

```sh
code --add-mcp '{"name":"plainsignal","type":"http","url":"https://mcp.plainsignal.com/mcp"}'
```

### Any other client

Add a remote MCP server with the URL `https://mcp.plainsignal.com/mcp` and the Streamable HTTP
transport. A client that does not support OAuth can sign in through a bridge such as
[`mcp-remote`](https://www.npmjs.com/package/mcp-remote):

```json
{
  "mcpServers": {
    "plainsignal": {
      "command": "npx",
      "args": ["-y", "mcp-remote", "https://mcp.plainsignal.com/mcp"]
    }
  }
}
```

## Try it

```text
How did my website do last week compared with the week before?
Which referrers sent the most visitors this month?
Which pages do visitors from Germany open most?
Show my top products by revenue last month.
How many events did my organization use in November?
```

## Tools

| Tool | What it does |
| --- | --- |
| `whoAmI` | The signed-in user, their organizations and what their role allows |
| `listDomains` | Every website the user can see, with the ids the other tools need and its timezone |
| `getDomain` | One website: name, timezone, data region and whether subdomains are tracked |
| `createDomain` | Adds a website to an organization |
| `queryAnalytics` | The overview for a period: visitors, page views, bounce rate, visit duration and the top lists |
| `getBreakdown` | Page views broken down by one dimension, such as page, referrer, country or campaign |
| `getReport` | The sales, checkout behavior or bot traffic report |
| `listUsages` | Events counted per website and day in a billing month |
| `createExport` | Starts an export of a month of raw events |
| `listExports` | Exports and their status |
| `getExportDownloadUrl` | The download link of a finished export |

Every tool but `createDomain` and `createExport` only reads. The server also serves a
`plainsignal` skill with worked examples at `skill://plainsignal/SKILL.md`.

## What is in this repository

| Path | What it is |
| --- | --- |
| `server.json` | The MCP Registry entry |
| `plugin/claude/` | Claude Code plugin, listed by `.claude-plugin/marketplace.json` |
| `plugin/codex/` | Codex plugin, listed by `.agents/plugins/marketplace.json` |
| `plugin/cursor/` | Cursor plugin, listed by `.cursor-plugin/marketplace.json` |
| `gemini-extension.json`, `plugin/gemini/` | Gemini CLI extension; Gemini reads the manifest from the repository root |

Every plugin connects to the same URL, and the Claude, Codex and Cursor plugins carry the same
skill. CI checks both, and validates `server.json` with the registry's publisher.

## Releasing

Bump `version` in the manifest you changed. To update the registry entry, push a tag:

```sh
git tag v1.0.1
git push origin v1.0.1
```

The tag's version is written into `server.json`, which is then published to the MCP Registry
with GitHub's OIDC login, which grants the `io.github.plainsignal/*` namespace.

## Links

- [PlainSignal](https://plainsignal.com)
- [Privacy policy](https://app.plainsignal.com/privacy.html)
- [Terms of service](https://app.plainsignal.com/tos.html)
- [Issues](https://github.com/plainsignal/plainsignal-mcp/issues)

## License

[Apache License 2.0](LICENSE).
