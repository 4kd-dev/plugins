# 4kd for Codex and Claude

Try a change to an app you use. Your assistant builds an interactive copy with sample data, and 4kd saves each version so you can compare and share it.

## Codex

Run both commands in your terminal.

```sh
codex plugin marketplace add 4kd-dev/plugins
codex plugin add 4kd@4kd
```

## Claude

In Claude Code, enter the following in a session.

```text
/plugin install 4kd --marketplace 4kd-dev/plugins
```

From a terminal, use `claude plugin install 4kd --marketplace 4kd-dev/plugins`.

In Claude Desktop or Cowork, open **Customize → Plugins**, choose **Add marketplace**, and add `https://github.com/4kd-dev/plugins` as a repository. Install **4kd** from that marketplace.

## Try it

Start a new chat and follow the sign-in prompt. Check the app name and callback address before approving access to your 4kd account.

Open a workflow you have permission to inspect. Ask your assistant to use 4kd to try a change. For example, “Use 4kd to recreate this page with synthetic data and let me assign several tasks at once.”

Your client supplies the model and browser access. If it cannot see the app, provide a redacted screenshot or describe the workflow. Inspect the result before sharing. No production credentials belong in a prototype.

The remote server is https://app.4kd.dev/mcp. You can also connect it directly from a compatible MCP client with OAuth. Revoke a connection in 4kd under Connect your AI.
