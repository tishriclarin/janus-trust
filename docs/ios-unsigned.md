# Unsigned iOS artifact
CI packages the ARM64 Release app into Payload/JanusTrust.app and uploads an unsigned IPA only after simulator tests. This is not installable until signed. On a Mac, use Xcode with an authorized Apple development team, select an appropriate bundle ID and connected iPhone, enable Developer Mode if required, and build/run. For distribution use an authorized Xcode archive/export with matching provisioning and entitlements. Never upload signing keys to the repository. Verify empty state, biometric denial/cancellation, backgrounding, accessibility, and absence of external traffic on a physical device. No production services or accounts are provisioned.

## Package on a team Mac

Use a Mac with Xcode, XcodeGen, Python 3, the Rust aarch64-apple-ios target, and a paired iPhone. In Xcode configure the team's signing identity and a development profile covering the app bundle ID and phone. Then run from the repository root:

```bash
bash ios/package-development.sh "$TEAM_ID" "$IPHONE_UDID" JanusTrust-development.ipa
```

The script builds Release, checks the ARM64 binary, signature, team, profile expiration and device membership, and packages the signed app. Install with Apple Configurator on the specified iPhone. Record the commit, device model, iOS version and first-launch counts under P11. Keep the IPA within the development team because its embedded profile contains device identifiers.
