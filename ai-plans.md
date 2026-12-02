# AI execution plan

| ID | Master task | Work and acceptance | Status |
| --- | --- | --- | --- |
| A01 | P01 | Link Rust allowlist to the local approval flow and identify the bundled requester. | Implemented, iOS build pending |
| A02 | P01 | Run policy tests and a simulator build in GitHub Actions. | Workflow added, run pending |
| A03 | P04 | Authenticate registered callers and bind each approval to an immutable request ID, account, audience, action and expiry. Verify replay, cancellation and concurrent use. | Open |
| A04 | P05 | Integrate provider OAuth using registered redirect, PKCE and state. Keep tokens isolated and encrypt retained sensitive data. | Depends on P03 and P04 |
| A05 | P06 | Exercise a read-only operation through the supported client. Verify rejection after expiry and revocation and review audit redaction. | Depends on P05 |
