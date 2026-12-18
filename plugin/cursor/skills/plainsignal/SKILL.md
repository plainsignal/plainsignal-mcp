---
name: plainsignal
description: Answer questions about a website's traffic, sources, pages, devices, e-commerce sales, checkout funnel, bot traffic and usage with the PlainSignal MCP tools, add websites, and export raw events. Use when the user asks how their site is doing, where visitors come from, which pages or campaigns perform, or what their PlainSignal usage is.
---

# PlainSignal analytics

The `plainsignal` MCP server (`https://mcp.plainsignal.com/mcp`) reads what the signed-in
user can see in the PlainSignal app.

1. Call `listDomains` once. Every other call needs the `organizationId` and `domainId` it
   returns. Use the website's `timezone` to turn "yesterday" or "last month" into RFC 3339
   `periodFrom` and `periodTo`.
2. Choose the tool for the question:
   - The site's overall numbers or trends: `queryAnalytics`.
   - "Which pages / referrers / countries…": `getBreakdown` with `by`.
   - Revenue, the checkout funnel or bots: `getReport` with `report` set to `sales`,
     `checkoutBehavior` or `botTraffic`.
   - Billing volume: `listUsages`.
   - A new website: `createDomain`. It has no data until its tracking script is on the site.
   - Raw data: `createExport`, then `listExports` until it is ready, then
     `getExportDownloadUrl`.
3. To drill down, pass a row's `id` as a filter: `{"type": "country", "values": ["DE"]}`.
   Values of one type are ORed, and different types are ANDed.
4. On `forbidden`, call `whoAmI` and explain which role is missing.

Compare against the previous period by making the same call with the earlier dates. Report the
change as a percentage, and never invent numbers the tools did not return.

The server also serves this skill with worked examples and references at
`skill://plainsignal/SKILL.md`; read it for filter names, report breakdowns and exports.

If a tool answers 401 or the server is not connected, ask the user to sign in to PlainSignal
from their client's MCP settings. Never ask them to paste a token into the chat.
