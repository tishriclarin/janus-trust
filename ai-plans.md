# AI execution plan

| ID | Master task | Work and acceptance | Status |
| --- | --- | --- | --- |
| A01 | P01 | Link Rust allowlist to the local approval flow and identify the bundled requester. | Implemented and built on the iOS simulator |
| A02 | P01 | Run policy tests and a simulator build in GitHub Actions. | Rust tests, simulator build and requester/revocation UI test passed in [GitHub Actions run 46895782352](https://github.com/tishriclarin/janus-trust/actions/runs/46895782352) |
| A03 | P04 | Authenticate registered callers and bind each approval to an immutable request ID, account, audience, action and expiry. Verify replay, cancellation and concurrent use. | Open |
| A04 | P05 | Integrate provider OAuth using registered redirect, PKCE and state. Keep tokens isolated and encrypt retained sensitive data. | Depends on P03 and P04 |
| A05 | P06 | Exercise a read-only operation through the supported client. Verify rejection after expiry and revocation and review audit redaction. | Depends on P05 |
| A06 | P07 | Run the isolated synthetic renderer, verify reconnect and rejection of unlisted paths. Record real SSH and device results separately. | Two server tests passed, physical and SSH checks pending |
| A07 | P09 | Review the engineering revision, preserve project exceptions, publish architecture and trace verification to the master plan. | Repository records completed |
| A08 | P02, P08 | Supply simulator tests and release checklist. Collect device model, OS, commit, installation, upgrade and rollback results from the tester. | UI test and procedure committed, physical evidence pending |

For A03, register a requester identity independently of request content. Bind the subject, provider account, action, expiry and one-time request ID at both approval and execution. Exercise duplicate callbacks, concurrent grant use and revocation. For A04, introduce persistence only after a key custody design and provider registration are available. For A05, use a dedicated test account and exercise one authorized operation followed by attempts after expiry and explicit revoke. Record outcomes before enabling production traffic.

Update these entries and the matching P task in the same change. Release gates and test commands are in docs/verification.md.

| ID | Master task | Work and acceptance | Status |
| --- | --- | --- | --- |
| A09 | P10 | Default empty UI; isolate demo behind debug launch flag; add UI regression and unsigned ARM64 build | Verified ARM64 Release build and three Debug plus three Release simulator tests in [run 46913167436](https://github.com/tishriclarin/janus-trust/actions/runs/46913167436) |
| A10 | P11 | Record signed installation and physical iPhone verification using ios/package-development.sh; signed export requires team Mac and paired device | Human dependency pending |
| A11 | P12 | Cross-platform architecture and adapters | Deferred by owner |

| A12 | P13 | Add empty native navigation and unsigned device artifact | [Unsigned device IPA](https://github.com/tishriclarin/janus-trust/actions/runs/46913167436/artifacts/15622624242) published for 14859d9; signing and physical verification pending |
| A13 | P14 | Integrate reviewed crypto, provisioning, storage, revocation and replay protection | Open |
| A14 | P15 | Initialize orchestration configuration; discover shared libraries | Local bootstrap; shared engine pending |
