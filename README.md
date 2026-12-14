<p align="center">
  <img src="assets/logo.svg" width="88" height="88" alt="Anchor Browser" />
</p>

<h1 align="center">Anchor Browser MCP Plugins</h1>

<p align="center">
  <b>Cloud browsers for AI agents, as tools your agent already knows how to call.</b><br />
  Hosted MCP servers for <a href="https://anchorbrowser.io">Anchor Browser</a>, packaged for five clients. Sign in on first use: there is no API key to paste and nothing runs on your machine.
</p>

<p align="center">
  <a href="https://docs.anchorbrowser.io/advanced/mcp"><img src="https://img.shields.io/badge/Docs-MCP-1378D1?style=for-the-badge&labelColor=0B0C0E" alt="MCP docs" /></a>
  <a href="https://clawhub.ai/anchorbrowser/plugins/anchorbrowser"><img src="https://img.shields.io/badge/ClawHub-anchorbrowser-1378D1?style=for-the-badge&labelColor=0B0C0E" alt="ClawHub listing" /></a>
  <a href="https://app.anchorbrowser.io"><img src="https://img.shields.io/badge/Account-sign_up-E5DEC9?style=for-the-badge&labelColor=0B0C0E" alt="Create an account" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-E5DEC9?style=for-the-badge&labelColor=0B0C0E" alt="MIT" /></a>
</p>

---

## The servers

| Server | URL | What it holds |
| :--- | :--- | :--- |
| `anchor` | `https://api.anchorbrowser.io/v1/mcp` | 29 tools: web tasks from a prompt, verified site actions, saved automations, managed logins with MFA, browser sessions with proxies and captcha solving, docs search, and the rest of the API |
| `anchor-browser` | `https://api.anchorbrowser.io/v1/mcp/browser` | 25 tools that drive a live page step by step: navigate, snapshot, click, type, screenshots, network and console logs |
| `anchor-actions` | `https://api.anchorbrowser.io/v1/mcp/actions/<domain>` | Verified, deterministic actions for one site, as typed tools with no AI steps |

Start with `anchor`. It covers every job on its own. Add `anchor-browser` when the agent should drive the page itself.

## Install

Pick your client. Details for each are below the grid.

<table>
<tr>
<td valign="top">
<h3><img src="assets/logos/claude.svg" width="28" height="28" alt="">&nbsp; <a href="#claude-code">Claude Code</a></h3>
<pre>claude plugin marketplace add anchorbrowser/anchor-mcp-plugin
claude plugin install anchorbrowser@anchorbrowser</pre>
</td>
<td valign="top">
<h3><picture><source media="(prefers-color-scheme: dark)" srcset="assets/logos/cursor-dark.svg"><img src="assets/logos/cursor.svg" width="28" height="28" alt=""></picture>&nbsp; <a href="#cursor">Cursor</a></h3>
Install <b>Anchor Browser</b> from the Cursor marketplace, or add this repository as a plugin marketplace.
</td>
</tr>
<tr>
<td valign="top">
<h3><picture><source media="(prefers-color-scheme: dark)" srcset="assets/logos/grok-dark.svg"><img src="assets/logos/grok.svg" width="28" height="28" alt=""></picture>&nbsp; <a href="#grok-build">Grok Build</a></h3>
<pre>grok plugin install anchorbrowser --trust</pre>
</td>
<td valign="top">
<h3><img src="assets/logos/antigravity.svg" width="28" height="28" alt="">&nbsp; <a href="#antigravity">Antigravity</a></h3>
Install the <a href="antigravity/"><code>antigravity/</code></a> folder of this repo with <code>agy plugin install</code>. The full command is under <a href="#antigravity">Antigravity</a>.
</td>
</tr>
<tr>
<td valign="top">
<h3><img src="assets/logos/openclaw.svg" width="28" height="28" alt="">&nbsp; <a href="#openclaw">OpenClaw</a></h3>
<pre>openclaw plugins install clawhub:@anchorbrowser/anchorbrowser</pre>
</td>
<td valign="top">
<h3>Any other MCP client</h3>
Add <code>https://api.anchorbrowser.io/v1/mcp</code> as a streamable HTTP server and sign in when the client asks. See the <a href="https://docs.anchorbrowser.io/advanced/mcp">MCP docs</a>.
</td>
</tr>
</table>

Then ask for something on the web:

> Open news.ycombinator.com in an Anchor browser and return the top 5 stories with title, points and link.

> This store shows a bot check. Which session settings should I try, and why?

Looking for the SDK instead of tools? That is the other Anchor plugin, [anchorbrowser-plugin](https://github.com/anchorbrowser/anchorbrowser-plugin): the same skill, with an API key and the TypeScript or Python SDK.

## Install details

### Claude Code

```bash
claude plugin marketplace add anchorbrowser/anchor-mcp-plugin
claude plugin install anchorbrowser@anchorbrowser
```

`anchorbrowser` connects the `anchor` server. The live-control and site-action plugins install the same way, as `anchor-browser@anchorbrowser` and `anchor-actions@anchorbrowser`. Claude Code asks for the site domain when `anchor-actions` is enabled: a bare domain such as `amazon.com`.

### Cursor

Install from the Cursor marketplace, or add this repository as a plugin marketplace. The three plugins are `anchor`, `anchor-browser` and `anchor-actions`.

### Grok Build

Grok gets one plugin, `anchorbrowser`, that bundles the `anchor` and `anchor-browser` servers (see [`grok/`](grok/)):

```bash
grok plugin install anchorbrowser --trust
```

Or add this repository as a marketplace, or skip plugins and register the servers directly:

```bash
grok plugin marketplace add anchorbrowser/anchor-mcp-plugin

grok mcp add --transport http anchor https://api.anchorbrowser.io/v1/mcp
grok mcp add --transport http anchor-browser https://api.anchorbrowser.io/v1/mcp/browser
grok mcp add --transport http anchor-amazon https://api.anchorbrowser.io/v1/mcp/actions/amazon.com
```

`.grok/config.toml` has the two servers with fixed URLs. Actions stay out of the plugin and that file because the domain is part of the URL.

### Antigravity

Antigravity gets one plugin, `anchorbrowser`, that bundles all three servers and the `anchorbrowser` skill (see [`antigravity/`](antigravity/)). Inside Antigravity the servers are named `anchor`, `browser` and `actions`, which keeps tool names within Antigravity's length limit:

```bash
agy plugin install https://github.com/anchorbrowser/anchor-mcp-plugin/tree/main/antigravity
```

Install that folder, not the repository root, or Antigravity also imports the Claude Code plugins as separate entries. Run `/plugin`, expand **anchorbrowser** under Installed, and choose **Sign in** for each server. Site actions for any domain run through the bundled `actions` server (`https://api.anchorbrowser.io/v1/mcp/actions`); to get one site's actions as their own tools, add it as a server:

```bash
agy mcp add anchor-amazon https://api.anchorbrowser.io/v1/mcp/actions/amazon.com
```

### OpenClaw

OpenClaw gets one plugin, `@anchorbrowser/anchorbrowser`, published on [ClawHub](https://clawhub.ai/anchorbrowser/plugins/anchorbrowser) from [`openclaw/`](openclaw/). It connects the `anchor` server under the name `anchorbrowser` and bundles the `anchorbrowser` skill:

```bash
openclaw plugins install clawhub:@anchorbrowser/anchorbrowser
```

Open **Anchor Browser** under **Plugins** in the OpenClaw Control UI and choose **Sign in** under **Accounts**. The plugin needs OpenClaw 2026.11.10 or newer.

## The skill

The OpenClaw plugin ships the `anchorbrowser` skill: a short guide that sends the agent to one reference file for the job (session configuration, a blocked run, logins, tasks, single-page extraction, the MCP tools, the SDKs) and points at the [Anchor docs](https://docs.anchorbrowser.io) for request bodies and limits.

It is maintained in [anchorbrowser/skills](https://github.com/anchorbrowser/skills). `skill.lock.json` names the commit this repo carries, and `node scripts/sync-skill.mjs` copies it into [`openclaw/skills/anchorbrowser/`](openclaw/skills/anchorbrowser/). `node scripts/sync-skill.mjs --check` fails when the copy differs, so change the skill there, not here.

To use the skill with another client, install it on its own:

```bash
npx skills add anchorbrowser/skills --skill anchorbrowser
```

## Several sites at once

The `anchor-actions` plugin holds one domain per install. To use more than one site in parallel, add each as its own MCP server with a name that carries the site, in any client:

```bash
claude mcp add --transport http anchor-amazon   https://api.anchorbrowser.io/v1/mcp/actions/amazon.com
claude mcp add --transport http anchor-linkedin https://api.anchorbrowser.io/v1/mcp/actions/linkedin.com
```

The servers share one sign-in, and tool names are prefixed with the site, so they do not collide.

## Resources

| | |
| :--- | :--- |
| Anchor Browser | [anchorbrowser.io](https://anchorbrowser.io) · [docs](https://docs.anchorbrowser.io) · [MCP docs](https://docs.anchorbrowser.io/advanced/mcp) |
| Related repos | [anchorbrowser-plugin](https://github.com/anchorbrowser/anchorbrowser-plugin) (SDK plugin) · [skills](https://github.com/anchorbrowser/skills) (skill source) |
| Client docs | [Claude Code](https://code.claude.com/docs/en/discover-plugins) · [Cursor](https://cursor.com/docs/plugins) · [Grok](https://docs.x.ai/build/features/skills-plugins-marketplaces) · [OpenClaw](https://docs.openclaw.ai/tools/plugin) |
