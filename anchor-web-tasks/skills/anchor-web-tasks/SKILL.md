---
name: anchor-web-tasks
description: Run a task on a public website in an Anchor cloud browser and bring back the result. Use when a task needs a real browser to open pages, click through a flow, read what a page shows after it loads, or return structured data from a site.
---

# Anchor web tasks

Anchor runs a browser in the cloud and carries out a task you describe in plain language. Each task starts in a new browser that the task opened itself and that is discarded when the session ends.

## When to use it

- The answer is on a web page that only shows its content after scripts run.
- The job takes several steps on a site: open a page, search, open a result, read a value.
- The user wants data from a page in a fixed shape, such as a list of titles and prices.

Use your own knowledge or a plain fetch when the task does not need a browser.

## Look for a verified action first

For a goal on a well-known site, call `find_actions` with the site and a few words about the goal. A verified action replays recorded steps with no AI steps, so it is fast and gives the same run for the same input. Run it with `run_action`, passing the action's name and the input its schema asks for. It returns the output and the id of the session it ran in.

If nothing fits, do not try other spellings. Use `perform_web_task`.

## How to run a task

1. Call `perform_web_task` with the goal. Say which site to start on, what to do there and what to return. Ask for a structure when you need one.
2. A long task returns before it finishes. Call `get_web_task_status` until it reports a result or an error.
3. Read the result. If the task reports an error, tell the user what the task reported. Do not report success.
4. Call `end_session` when you are done with the session a task or an action used. `get_session` shows whether it is still running.

Write the goal the way you would brief a person: one clear outcome, the starting address, and the fields you want back.

## Limits

- Tasks run without any user account on the site. Do not ask the user for account details, and do not put any in a task.
- If a site refuses the visit or asks for an account, stop and tell the user. Do not look for a way around it.
- A task acts on a live site. Before a task that submits a form, places an order or changes anything, confirm with the user.
- If a site limits how often it can be called, wait before trying again.

## Looking things up

`search_docs` finds pages in the Anchor documentation and `read_doc` returns one page. Use them to check what a tool accepts before you guess.
