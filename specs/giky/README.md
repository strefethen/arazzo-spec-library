# Giky video task recovery

This workflow reads an existing task ID and allows one retry over the same GET route when it sees `needs_review`. A mismatched ID or failed task stops the workflow. The example does not start new work, download a result, or send a credential.

## Run the fixture checks

```sh
python3 scripts/verify.py giky.task-recovery
```

The success fixture first returns `needs_review` and then `succeeded` for the same ID. The failure fixtures verify that a terminal failure or a mismatched task ID results in a single GET. The result URL is synthetic and stays in the CLI output.

The OpenAPI subset targets a reserved `.invalid` domain. The verifier rebases it to loopback. The [live Giky task contract](https://gikyapi.com/openapi.json) requires a server-side key to read a real task. Keep the accepted ID across worker restarts and use the published minimum polling interval on the live API. The fixture uses no delay for its one retry.
