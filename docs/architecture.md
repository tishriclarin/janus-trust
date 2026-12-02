# Architecture and trust boundaries

The current app runs entirely on the iPhone. Its built-in fixture supplies the requester, operation and destination. Swift displays those details and calls janus_demo_duration in the Rust static library. Rust accepts the fixture and one of four durations. Swift requests biometric approval and retains the expiry in view state. Backgrounding or revocation invalidates pending callbacks. Google opens separately in the system browser. Only the user and the selected credential provider participate in browser sign-in.

| Asset or threat | Current control | Release gate |
| --- | --- | --- |
| Impersonated caller | Only the compiled local fixture can enter the approval screen | Register callers, authenticate requests and display identity from registration |
| Stale approval | Per-attempt ID, background invalidation, local revoke | Bind server grant to account, client, action, audience and expiry and test concurrent use |
| Passwords and tokens | No credential input or persistent secret store in prototype | Provider OAuth registration, PKCE, callback validation, encrypted storage, redacted audit |
| Remote tester | Synthetic app-only renderer over SSH, independent per browser tab | Review deployment and isolation before any production use |
| Device time change | Countdown is informational and local | Enforce expiry at the broker and use a monotonic local elapsed timer |

The proposed online broker receives an authenticated operation request, obtains explicit device approval, calls only the provider API authorized for that operation and returns its result. Provider credentials stay inside the broker trust boundary. A future server uses TLS through NGINX, encrypted sensitive fields and separate key custody. Provider registration, a real client, device-bound proof and server enforcement are outstanding.
