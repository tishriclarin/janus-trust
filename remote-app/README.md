# Synthetic remote preview

Run `python3 remote-app/server.py` on a dedicated test host. From the tester's machine run `ssh -N -L 127.0.0.1:8765:127.0.0.1:8765 tester@HOST` using a provisioned SSH account and verified host key. Open http://127.0.0.1:8765/ locally. Stop the tunnel and server to tear down. All local users of either endpoint can reach its loopback listener, so use single-user test hosts.

SSH authenticates remote access and encrypts transport. HTTP serves one fixed synthetic page. Input, keyboard, touch, viewport adaptation, simulated approval, timeout and revocation run in the browser. Reload starts a fresh session. Each tab has independent in-memory state. The preview has no device capture, provider access, credential field or production endpoint. Production deployment is pending security review and explicit authorization.

Run `python3 -m unittest discover -s remote-app/tests -v`. Verify rotation, touch, keyboard and reconnect manually in the target browser. Native biometrics and accessibility require separate physical-device tests.
