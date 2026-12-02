# JanusTrust master plan

Deliver a Rust-first iOS broker that lets a person see who requests access, to what destination, for what action and for how long. The first milestone is a native local approval demo with synthetic remote preview. Production acceptance requires a real authenticated request and enforcement at the provider boundary.

| ID | Owner | Work and acceptance | Depends on | Schedule | Status and evidence |
| --- | --- | --- | --- | --- | --- |
| P01 | AI | Package Rust policy, iOS approval UI, tests and build workflow | — | Prototype | Simulator build and UI test passed in [GitHub Actions run 46895782352](https://github.com/tishriclarin/janus-trust/actions/runs/46895782352) |
| P02 | Human device tester | Sign and install, verify biometrics, Apple Passwords, accessibility, lifecycle, upgrade and rollback | P01 | After simulator build | Pending, see docs/verification.md |
| P03 | Human provider admin | Register OAuth client, callback and test account with approved Business Profile API access | — | Before integration | Pending |
| P04 | AI | Authenticate callers, bind signed single-use approvals to requests and enforce expiration/revocation server-side | P01 | Broker milestone | Rust local policy only, production broker open |
| P05 | AI | Integrate registered OAuth flow, encrypted provider tokens and authorized read-only provider operation | P03, P04 | Provider milestone | Open |
| P06 | AI and human reviewer | Verify supported ChatGPT interface end to end, review replay, isolation, logging and release evidence | P02, P05 | Release candidate | Open |
| P07 | AI and device tester | Deliver synthetic app-only remote rendering, test isolation, reconnect, native input and access control | P01 | Prototype | Renderer and two local server tests passed, device/SSH validation pending |
| P08 | Owner | Confirm licensing, distribution, deployment environment and signing | P06, P07 | Before external release | Pending |
| P09 | AI | Apply VSS-IT v1.0.0 and mobile amendment, publish architecture, threat model, branding and repository instructions | P01 | Prototype | See AGENTS.md, project.toml and docs/ |

Dates for the provider review and signed release depend on external approval. Owners record the actual date, commit and build or device evidence when each milestone closes.

## iOS-first scope update — 2026-12-02
| ID | Owner | Work and acceptance | Depends on | Schedule | Status |
| --- | --- | --- | --- | --- | --- | --- |
| P10 | AI | Empty default iOS UI; synthetic demo debug-only; no provisioned identities or grants; compile simulator and ARM64 device target | P01 | Current | Verified ARM64 Release build and three Debug plus three Release simulator tests in [run 46913167436](https://github.com/tishriclarin/janus-trust/actions/runs/46913167436) |
| P11 | Human | Sign, install and verify empty state on iPhone using ios/package-development.sh; signed export requires team Mac and paired device | P10 | After CI | Pending |
| P12 | AI | Android, macOS, Windows, Linux adapters using shared Rust policy | P04 | Deferred by owner | Not started; no current compilation required |

## Current acceptance expansion
| P13 | AI | Native empty management modules and unsigned IPA artifact | P10 | Current | [Unsigned device IPA](https://github.com/tishriclarin/janus-trust/actions/runs/46913167436/artifacts/15622624242) published for 14859d9; signing and physical verification pending |
| P14 | AI | Independent cryptographic trust, key custody, replay and encrypted persistence | P04 | Current | Open; no production access |
| P15 | AI | Orchestration bootstrap and reusable library discovery | P09 | Current | Local configuration; shared engine pending |
