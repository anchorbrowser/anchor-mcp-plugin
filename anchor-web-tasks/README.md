# Anchor Browser Web Research

Give Claude a public HTTPS link and a question. Anchor renders the page in a cloud browser so Claude can read content that appears after JavaScript runs, quote the relevant passage and link back to its source.

## Try it

- **Compare plans.** Give Claude two pricing URLs and ask which plans support 25 concurrent sessions. Ask for the price, billing period and a short quote for each limit. If a page only shows annual rates, Claude should label them that way.
- **Check a technical claim.** Ask Claude to find “Retry-After” on https://www.rfc-editor.org/rfc/rfc9110.html and quote the section that defines its two formats.
- **Check the layout.** Ask Claude to capture https://anchorbrowser.io/pricing and identify which plan names and limits are visible in the screenshot. A plan can appear in the page text outside the visible area.

## How it works

The research skill uses two read-only tools on Anchor's hosted MCP server at `https://api.anchorbrowser.io/v1/mcp/research`.

| Tool | What you get |
| --- | --- |
| `read_page` | Up to 12,000 characters of rendered Markdown, its URL and character offset, and a continuation offset when more text is available. An optional screenshot shows the browser viewport. |
| `find_on_page` | Passages around the first 12 literal, case-insensitive matches on a single page, with positions in the text. |

Each call loads the page again. Prices, content and positions can change between calls. The plugin has no search index, browser controls, saved logins or access to your browsing history. It cannot interact with a form or open an authenticated page on your behalf.

## Account, data and cost

Connect your [Anchor Browser account](https://app.anchorbrowser.io) through OAuth. [Anchor usage charges](https://anchorbrowser.io/pricing) apply to page loads, including repeat reads.

Claude sends Anchor the URL and any search text, offset or screenshot option the tool needs. Anchor's cloud browser visits the page, and Claude receives the requested text and any screenshot. Use public links only. Keep credentials, private links and sensitive search terms out of requests.

[Documentation](https://docs.anchorbrowser.io/advanced/mcp) · [Privacy policy](https://anchorbrowser.io/privacy-policy) · [Terms](https://anchorbrowser.io/terms) · [Support](mailto:support@anchorbrowser.io)
