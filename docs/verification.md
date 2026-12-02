# Verification and release criteria

| Check | Command or procedure | Evidence |
| --- | --- | --- |
| App-only preview routing, reconnect and concurrent reads | `python3 -m unittest discover -s remote-app/tests -v` | Two tests passed on Linux x86_64, Python 3.12.16. Twelve parallelized requests returned the same synthetic page. |
| Rust build script syntax | `bash -n ios/build-policy.sh` | Passed locally |
| Policy decisions, wrong destination, action, subject, expiry and revocation | `cargo test --locked --manifest-path core/Cargo.toml` | Passed in [GitHub Actions run 46895782352](https://github.com/tishriclarin/janus-trust/actions/runs/46895782352) |
| iOS simulator compilation and UI | See .github/workflows/check.yml for XcodeGen, architecture setup and xcodebuild | Build and UI test passed on macOS in [GitHub Actions run 46895782352](https://github.com/tishriclarin/janus-trust/actions/runs/46895782352) |
| iPhone installation, upgrade and rollback | Record model, OS, signing team, source SHA and Xcode version. Install on a clean device, then over the previous signed build. Exercise approval, cancel, expiry, background, restart and revoke. Reinstall previous signed build and repeat. | Owner/device tester pending |
| Accessibility and preview compatibility | Verify VoiceOver reading order, largest text, dark appearance, portrait/landscape, touch and keyboard input. Test SSH denial, dropped connection and shutdown on isolated test hosts. Record elapsed time, transferred bytes and runner resources. | Device tester pending |
| Real integration | Verify provider registration, device proof, read-only API call, denied operation after expiry/revocation and absence of sensitive logs against a dedicated account. | Requires broker, registered provider and client |
| Licensing | Owner chooses source and distribution terms before packaging a release. | Decision pending |

Current platform scope is iPhone on iOS 17 or later with an available biometric policy. iOS 17 is the inherited project setting. Device coverage percentages, latest OS compatibility and minimum secure production target have yet to be measured. The synthetic web renderer can be checked on Android, including a physical Samsung ARM64 phone. There is no Android native client in this prototype.

A production release requires a passing simulator build, acceptable physical-device results, broker and provider integration, independently reviewed authorization and storage controls, approved licensing, and an owner-approved signed build. Record these results in both plans against their task IDs.
