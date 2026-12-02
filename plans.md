# Master plan
- P01 Local iOS prototype and Rust bridge implemented. GitHub checks and physical-device verification pending.
- P02 Human: configure Xcode signing, install on physical iPhone, verify Face ID and Apple Passwords. Depends P01.
- P03 Human: register official OAuth client and request Business Profile API access. 
- P04 AI: implement Rust broker with authenticated requests, signed approval, replay protection, bounded grants, audit and revocation. Depends P01.
- P05 AI: integrate native OAuth session and secure token handling. Depends P03/P04.
- P06 Human/AI: verify supported ChatGPT interface, test end-to-end, security review. Depends P05.
