# Anchor Browser web tasks

Give Claude a cloud browser for one job at a time. You describe a task on a website, Anchor opens a new browser in its cloud, carries out the steps and returns the result. For sites Anchor already knows, Claude can run a verified action instead: recorded steps with no AI in the loop, so the same input gives the same run. Nothing is installed and nothing runs on your machine.

This plugin connects one hosted MCP server, `https://api.anchorbrowser.io/v1/mcp/tasks`, and adds one skill that tells Claude when and how to use it. You sign in with your Anchor account the first time a tool runs. There is no API key to paste.

## Install

```text
/plugin install anchor-web-tasks --marketplace anchorbrowser/anchor-mcp-plugin
```

## Tools

| Tool | What it does |
| --- | --- |
| `find_actions` | Finds verified actions for a site or a goal |
| `run_action` | Runs one verified action in a new cloud browser, with no AI steps |
| `perform_web_task` | Runs a task you describe in plain language in a new cloud browser |
| `get_web_task_status` | Returns the state and result of a task that is still running |
| `get_session` | Shows the browser session a task used |
| `end_session` | Ends that session |
| `search_docs` | Searches the Anchor documentation |
| `read_doc` | Returns one documentation page |

Every task and every action starts in a browser that the server opened for it. The server has no tool that attaches to an existing browser, a saved sign-in or a network setting.

## Example

```text
Use Anchor to open https://books.toscrape.com and return the title and price of the first three books.
```

## What data it sends

- The task text you or Claude write, and any address in it, go to `api.anchorbrowser.io`.
- The browser Anchor starts for the task visits the sites the task names. Those sites see a visit from Anchor's cloud, not from your machine.
- Results, and a recording of the session, are stored in your Anchor account. The session's browser is destroyed when it ends.
- The plugin reads no files and no environment variables on your machine.

Browser time and task steps are billed to the Anchor account you sign in with. See [pricing](https://anchorbrowser.io/pricing).

## Support

- Docs: https://docs.anchorbrowser.io/advanced/mcp
- Privacy policy: https://anchorbrowser.io/privacy-policy
- Email: support@anchorbrowser.io

The full Anchor plugin, with every tool of the main server, is in [`anchor/`](../anchor/).
