# JanusTrust
![JanusTrust banner](docs/assets/banner.svg)

[Architecture and threat model](docs/architecture.md) · [Verification](docs/verification.md) · [Master plan](plans.md) · [AI execution](ai-plans.md) · [Synthetic preview](remote-app/README.md)

This is not a working ChatGPT connector or a signed IPA. The iOS demo approves a local request using biometrics and opens Google's official page in the default browser, where Apple Passwords may Autofill. It does not capture credentials or give an AI access. The approval sheet identifies the local demo as the requester. Swift calls the Rust policy through a C bridge before starting biometric approval.

## Install for development
On a Mac with Xcode, XcodeGen and Rust installed, run `rustup target add aarch64-apple-ios aarch64-apple-ios-sim x86_64-apple-ios`. Then run `cd ios && xcodegen generate`, open JanusTrust.xcodeproj, select your signing team and unique bundle identifier, connect your iPhone, enable Developer Mode if prompted and run on the device. In iOS Settings > General > AutoFill & Passwords select Apple Passwords. No jailbreak or password export needed.

## Production architecture
Use ASWebAuthenticationSession only with a registered OAuth client, provider-approved callback, state, PKCE and proper issuer/audience verification. Keep provider tokens isolated in a trusted broker, never in AI prompts or tool output. A task-scoped grant authorizes only broker API operations, not arbitrary browsing. No cookie export or session transfer. Broker-side expiration and revocation deny future requests; provider-side revocation is separate. Do not retain refresh tokens unless explicitly required and approved. Use official service APIs, including Google Business Profile API if access is approved. ChatGPT integration requires an available supported client interface; not implemented. A generic website with no delegated API is not supported by this architecture.

## Validation
Run `cargo test --manifest-path core/Cargo.toml` on a Rust development machine. The Rust tests, preview tests, simulator build and requester/revocation UI test passed in [GitHub Actions run 46895782352](https://github.com/tishriclarin/janus-trust/actions/runs/46895782352). Signing and real-device verification remain open. Linux cannot compile SwiftUI or sign an IPA. No network server, token handling, or remote access implemented in this prototype.

## iOS-first unprovisioned build
Default launch has no registered applications, accounts, grants or provisioned identities. The synthetic demo is available only in Debug with `--synthetic-demo`. Production provisioning, provider integration and independent payload encryption are not implemented. Android and desktop compilation are deferred. The CI workflow also builds an unsigned generic iOS device target; signing and real device tests are separate.
