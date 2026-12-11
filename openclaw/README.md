# Anchor Browser for OpenClaw

Give OpenClaw a cloud browser through
[Anchor Browser's hosted MCP server](https://docs.anchorbrowser.io/advanced/mcp).
Ask for the outcome; OpenClaw picks the tools, and Anchor runs the browser in an
isolated cloud session.

## What you can do

- Run a web task in plain English and get the result back, with structured output when you ask for it.
- Open a browser session, navigate, click, type and take screenshots step by step.
- Reach sites that block plain HTTP clients, using proxies and CAPTCHA solving on plans that include them.
- Sign in to sites through managed identities, so the agent never sees the password.

For example:

```text
Open a cloud browser, go to news.ycombinator.com and list the top five stories with their links.
Check the price on this product page and take a screenshot.
```

## Install

```bash
openclaw plugins install clawhub:@anchorbrowser/anchorbrowser
```

A running Gateway loads the plugin as soon as it is installed; otherwise it
loads at the next start. The plugin requires OpenClaw 2026.11.10 or newer. It
registers no hooks and runs no code of its own.

## Sign in

The plugin declares one MCP server, `anchorbrowser`, at
`https://api.anchorbrowser.io/v1/mcp` with OAuth. OpenClaw owns the sign-in and
keeps the credential on the Gateway. The plugin never sees a token.

A Gateway administrator signs in from the plugin's page: open **Anchor Browser**
under **Plugins** and select **Sign in** under **Accounts**. You need an Anchor
Browser account; create one at [app.anchorbrowser.io](https://app.anchorbrowser.io).

Browser sessions and agent steps are billed to that Anchor account. See
[pricing](https://anchorbrowser.io/pricing).

## Bundled skill

The plugin ships one skill, `anchorbrowser`. Its `SKILL.md` is a short router: it tells the agent how to
look things up in the Anchor docs, then sends it to one file under `references/` for the job at hand
(session configuration, a blocked run, logins, tasks, single-page extraction, the MCP tools, the SDKs).
The skill is maintained in [anchorbrowser/skills](https://github.com/anchorbrowser/skills).

## Inspect the installation

```bash
openclaw plugins inspect anchorbrowser --runtime --json
```

The inspection should report the plugin as loaded, no hooks, and the
`anchorbrowser` MCP server. `openclaw skills list` shows the `anchorbrowser` skill as ready.

## License

MIT. See [LICENSE](LICENSE).
