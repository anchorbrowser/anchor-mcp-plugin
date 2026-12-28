# Anchor Browser Run Diagnostics

An Anchor workflow can finish with `COMPLETED` and still return an error. Paste a redacted result into Claude to see whether the task succeeded, what ended the session and which field to check next. Compare batches to see how a change affected reliability, duration and credits per successful result.

Version 2 replaces the web task runner with two analysis skills. It works from the records you provide in chat. It has no connector, hooks or executable scripts. It cannot open websites, retrieve sessions, change settings or rerun tasks.

## Diagnose a run

In Claude Code, try this example with sample data.

```text
/anchor-web-tasks:diagnose I expected three titles. Did this run deliver them?
{"data":{"status":"COMPLETED","result":{"success":false,"error":"Step limit reached"}}}
```

The workflow finished, but the task failed at its step limit. This result does not say why the steps ran out. The next useful evidence is a redacted summary of the last completed step.

## Compare configurations

Give each attempt a short alias. These sample rows use one session per attempt on the same workload. Each success means the expected output was present.

```text
/anchor-web-tasks:compare Did B reduce the credits spent per successful result?
group,attempt,outcome,duration_ms,credits_used
A,A1,success,4000,0.08
A,A2,failure,6000,0.04
B,B1,success,5000,0.09
B,B2,success,7000,0.09
```

A spent 0.12 credits for one success. B spent 0.18 for two, or 0.09 per success. B used 25% fewer credits per success in these four runs, even though its median task duration rose from 5 to 6 seconds. Two attempts per group are too few to establish a trend.

## Prepare your data

Use only the fields relevant to your question. For example, include the expected output, task status, error category, session exit reason or usage totals. Replace run and session IDs with consistent aliases. Remove account details, tokens, cookies, links, page content and personal data before sharing. Never paste a full session response or recording.

Claude processes what you share according to your Claude workspace settings. This plugin sends nothing to Anchor or other services and requires no Anchor sign-in. Analyzing supplied results uses no Anchor browser credits.

## Install in Claude Code

```sh
claude plugin marketplace add anchorbrowser/anchor-mcp-plugin
claude plugin install anchor-web-tasks@anchorbrowser
```

The package keeps its original install name, `anchor-web-tasks`. Start a new Claude Code session after installation.

[Task status](https://docs.anchorbrowser.io/agentic-browser-control/async-perform-web-task) · [Webhook events](https://docs.anchorbrowser.io/webhooks/events) · [Session limits](https://docs.anchorbrowser.io/advanced/session-timeout) · [Privacy](https://anchorbrowser.io/privacy-policy) · [Support](mailto:support@anchorbrowser.io)
