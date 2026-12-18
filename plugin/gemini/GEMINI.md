# PlainSignal

The `plainsignal` MCP server answers questions about the user's websites from their PlainSignal
analytics: traffic, sources, pages, devices, e-commerce sales, the checkout funnel, bot traffic
and usage. It can also add a website and export a month of raw events.

1. Call `listDomains` once. Every other call needs the `organizationId` and `domainId` it
   returns. Use the website's `timezone` to turn "yesterday" or "last month" into RFC 3339
   `periodFrom` and `periodTo`.
2. Choose the tool for the question:
   - The site's overall numbers or trends: `queryAnalytics`.
   - "Which pages / referrers / countries…": `getBreakdown` with `by`.
   - Revenue, the checkout funnel or bots: `getReport` with `report` set to `sales`,
     `checkoutBehavior` or `botTraffic`.
   - Billing volume: `listUsages`.
   - A new website: `createDomain`, only when the user asks.
   - Raw data: `createExport`, then `listExports` until it is ready, then
     `getExportDownloadUrl`.
3. To drill down, pass a row's `id` as a filter: `{"type": "country", "values": ["DE"]}`.
4. On `forbidden`, call `whoAmI` and explain which role is missing.

Report only numbers the tools returned. If the server answers 401, tell the user to run
`/mcp auth plainsignal` and sign in with their PlainSignal account.
