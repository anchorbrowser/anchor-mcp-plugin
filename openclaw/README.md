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
loads at the next start. The plugin registers no hooks and runs no code of its own.

## Requirements

- OpenClaw 2026.11.10 or newer.
- An Anchor Browser account. Create one at [app.anchorbrowser.io](https://app.anchorbrowser.io). The Free plan runs up to 5 browsers at a time.
- Proxies by country and CAPTCHA solving need the Starter plan or higher. Full stealth needs the Growth plan. See [plans and prices](https://docs.anchorbrowser.io/pricing).

## Sign in

The plugin declares one MCP server, `anchorbrowser`, at
`https://api.anchorbrowser.io/v1/mcp` with OAuth. OpenClaw owns the sign-in and
keeps the credential on the Gateway. The plugin never sees a token.

A Gateway administrator signs in from the plugin's page: open **Anchor Browser**
under **Plugins** and select **Sign in** under **Accounts**.

Browser sessions and agent steps are billed to that Anchor account. See
[pricing](https://anchorbrowser.io/pricing).

## Tools

The server gives the agent these tools. OpenClaw shows each one with the server
name in front, for example `anchorbrowser__perform_web_task`.

| Area | Tools |
| --- | --- |
| Web tasks | `perform_web_task`, `get_web_task_status` |
| Site actions | `search_action_index`, `get_action_index`, `execute_action_index` |
| Saved automations | `list_tasks`, `get_task`, `run_task`, `get_execution` |
| Managed logins | `list_applications`, `list_application_identities`, `create_identity`, `create_identity_link`, `create_reauth_link`, `reauthenticate_identity`, `get_identity`, `start_dynamic_auth`, `resolve_dynamic_auth`, `get_dynamic_auth_state`, `finalize_dynamic_auth` |
| Browser sessions | `create_session`, `get_session`, `end_session` |
| Docs | `search_docs`, `read_doc` |
| Everything else | `list_endpoints`, `get_endpoint`, `call_endpoint_read`, `call_endpoint_write` |

Long operations are asynchronous, so a tool call returns within a minute.
`perform_web_task` returns an ID, and `get_web_task_status` reports the result.
The [MCP reference](https://docs.anchorbrowser.io/advanced/mcp) describes each tool.

A session bills until it ends. Ask the agent to end the session when the work is
done, or call `end_session` yourself.

## Security and data

- Each browser session runs in its own virtual machine. Anchor destroys that machine when the session ends.
- Managed identities are logins that Anchor holds. Anchor signs in, handles MFA and keeps the credentials in its vault. No tool returns them to the agent.
- `create_identity` and the dynamic sign-in tools accept credentials or codes that a person gives in the conversation. A sign-in link from `create_identity_link` (new login) or `create_reauth_link` (existing identity) keeps the password out of the conversation.
- OpenClaw holds the OAuth credential for the MCP server. The plugin holds nothing.
- The [data retention](https://docs.anchorbrowser.io/security/data-retention) page lists what Anchor keeps after a session and for how long. [Zero Data Retention mode](https://docs.anchorbrowser.io/security/zdr-mode), available on request on the Enterprise plan, turns off video and log recordings.
- Anchor has SOC 2 Type II compliance and ISO 27001 certification, and is HIPAA and GDPR compliant. See [Trust & Security](https://docs.anchorbrowser.io/security).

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

## Help and links

- [OpenClaw guide in the Anchor docs](https://docs.anchorbrowser.io/integrations/coding-agents/openclaw), with the manual MCP setup and its troubleshooting steps.
- [Anchor Browser](https://anchorbrowser.io/), [privacy policy](https://anchorbrowser.io/privacy-policy) and [terms of use](https://anchorbrowser.io/terms).
- Support: [support@anchorbrowser.io](mailto:support@anchorbrowser.io).
- Source: [anchorbrowser/anchor-mcp-plugin](https://github.com/anchorbrowser/anchor-mcp-plugin/tree/main/openclaw).
- Releases: [CHANGELOG.md](CHANGELOG.md).

## License

MIT. See [LICENSE](LICENSE).
