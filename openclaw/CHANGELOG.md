# Changelog

## 0.2.2

- The homepage, privacy policy and terms of use links move from `openclaw.plugin.json` to `.codex-plugin/plugin.json`. ClawHub reads the listing links from either file. OpenClaw releases up to 2026.12.21-beta.3 do not accept these fields in the plugin manifest, so the ClawHub validator reported a warning.

## 0.2.1

- The manifest names the homepage, the privacy policy and the terms of use, so the ClawHub listing links to them.
- The README lists the tools by area, the plan each feature needs, and how sessions, credentials and recordings are handled.
- This changelog ships with the package.

## 0.2.0

- Bundles the `anchorbrowser` skill.

## 0.1.0

- First release: the hosted Anchor MCP server at `https://api.anchorbrowser.io/v1/mcp` with OAuth sign-in.
