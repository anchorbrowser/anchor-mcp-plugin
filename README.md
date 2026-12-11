# Anchor Browser plugins

Cloud browsers for AI agents, as three MCP plugins. Sign in on first use.

| Plugin | URL |
| --- | --- |
| `anchor` | `https://api.anchorbrowser.io/v1/mcp` |
| `anchor-browser` | `https://api.anchorbrowser.io/v1/mcp/browser` |
| `anchor-actions` | `https://api.anchorbrowser.io/v1/mcp/actions/${SITE_DOMAIN}` |

`anchor` is the one to start with: web tasks, verified site actions, saved automations, managed logins with MFA, and browser sessions. `anchor-browser` is step-by-step control of a live browser.

`anchor-actions` asks for `SITE_DOMAIN`, a bare domain such as `amazon.com`.

## Cursor

Install from the Cursor marketplace, or add this repository as a plugin marketplace.

## Claude Code

```bash
claude plugin marketplace add anchorbrowser/anchor-mcp-plugin
claude plugin install anchor@anchorbrowser
```

The same install names work for `anchor-browser` and `anchor-actions`. Claude Code asks for the site domain when `anchor-actions` is enabled.

## Grok Build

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

## Antigravity

Antigravity gets one plugin, `anchorbrowser`, that bundles the `anchor`, `anchor-browser` and `anchor-actions` servers (see [`antigravity/`](antigravity/)):

```bash
agy plugin install https://github.com/anchorbrowser/anchor-mcp-plugin/tree/main/antigravity
```

Install that folder, not the repository root, or Antigravity also imports the Claude Code plugins as separate entries. Run `/plugin`, expand **anchorbrowser** under Installed, and choose **Sign in** for each server. Site actions for any domain run through the bundled `anchor-actions` server (`https://api.anchorbrowser.io/v1/mcp/actions`); to get one site's actions as their own tools, add it as a server:

```bash
agy mcp add anchor-amazon https://api.anchorbrowser.io/v1/mcp/actions/amazon.com
```

## OpenClaw

OpenClaw gets one plugin, `@anchorbrowser/anchorbrowser`, published on [ClawHub](https://clawhub.ai) from [`openclaw/`](openclaw/). It declares the `anchor` server (`https://api.anchorbrowser.io/v1/mcp`) under the name `anchorbrowser`, and bundles a skill that tells the agent which Anchor tool to pick:

```bash
openclaw plugins install clawhub:@anchorbrowser/anchorbrowser
```

Open **Anchor Browser** under **Plugins** in the OpenClaw Control UI and choose **Sign in** under **Accounts**. The plugin needs OpenClaw 2026.11.10 or newer.

## Several sites at once

The `anchor-actions` plugin holds one domain per install. To use more than one site in parallel, add each as its own MCP server with a name that carries the site, in any client:

```bash
claude mcp add --transport http anchor-amazon   https://api.anchorbrowser.io/v1/mcp/actions/amazon.com
claude mcp add --transport http anchor-linkedin https://api.anchorbrowser.io/v1/mcp/actions/linkedin.com
```

The servers share one sign-in, and tool names are prefixed with the site, so they do not collide.
