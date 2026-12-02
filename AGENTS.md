# JanusTrust engineering instructions

Load the current approved VSS-IT Engineering Instructions, Engineering Standards and mobile amendment before development or testing. The reviewed sources are AGENTS(2).md and ENGINEERING.md v1.0.0 dated 2026-12-02, and vss-it-engineering-template-amendment.md effective 2026-12-02. The maintainer holds the source documents. A central Git URL and approved machine-readable revision have yet to be established for this checkout. Record a revision change or retrieval failure.

Read plans.md and ai-plans.md together. Update both with changes in scope, implementation or verification. Use Rust for policy and Swift for SwiftUI, scene lifecycle and LocalAuthentication. Keep provider credentials and actual approval surfaces out of previews, fixtures, screenshots and logs. Bind production requests to authenticated identities before showing them. Never promote a preview result into a broker grant.

Use docs/verification.md for commands and evidence. Keep CI, human testing, provider registration and release approval distinct. Preserve prior work. Release licensing remains an owner decision.
