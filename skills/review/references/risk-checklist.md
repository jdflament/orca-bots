# Risk checklist

Use the rows that match what the diff touches. Each hit is a finding with `file:line`.

| Touches | Check |
| --- | --- |
| Stored data, schema | Existing data still loads; a format change ships with a migration and a fallback for old data |
| Auth, tokens, permissions | The check sits where the data is read, not only in the UI; default deny; tokens never logged or sent elsewhere |
| IPC, API, events | Contracts rule in `code-quality`; every caller updated in the same PR |
| Dependency bump | Changelog read; major bump is a sensitive action; lockfile diff matches |
| CI config, release workflows | Change is on purpose and in the brief; no secret printed; required checks still run |
| Privacy | No data leaves the device or account unless the PR says why |
| Concurrency, retries | Owner for each timer, listener, subscription; idempotent retries; timeouts set |
| Errors, logging | Failures returned or logged once at the right level; no secrets in logs |
| UI | `ui-check` run; screenshots current for the head |
| Tests | The tests `code-quality` requires exist and would fail without the change |
