# Project type: Mobile app

iOS, Android or cross-platform apps (Swift, Kotlin, Flutter, React Native…) installed on users' devices.

Standards: [OWASP Mobile Top 10 2024](https://owasp.org/www-project-mobile-top-10/) for the risks, and [OWASP MASVS](https://mas.owasp.org/MASVS/) (Mobile Application Security Verification Standard) for testable controls, with the MASTG testing guide alongside.
Applies when: the project ships an app to a device. The backend it talks to is usually its own [API](api.md) project type.

The key difference from the web: **the device is in the attacker's hands.** Anything shipped in the app (keys, logic, flags) can be read or changed, so real security decisions live on the server.

Each category below is stack-neutral. Its smells, tests and fixes for your technology live in your **Security rules: <stack>** doc (e.g. Security rules: Swift/iOS, Security rules: Kotlin/Android, Security rules: Flutter).

## Categories

1. **Improper credential usage (M1).** *Look for:* API keys, secrets or credentials hardcoded in the app or its config; credentials sent without protection. *Prove it:* a build scan finds no secrets; a test that the app gets short-lived tokens from the backend instead.
2. **Inadequate supply chain security (M2).** *Look for:* unvetted or outdated SDKs and libraries, unsigned builds, an unprotected build pipeline. *Prove it:* a dependency audit in CI; release builds are signed.
3. **Insecure authentication and authorization (M3).** *Look for:* authorization decided in the app instead of the server, local-only checks (a flag that unlocks premium), weak session handling. *Prove it:* the backend refuses the action when called directly without the right token.
4. **Insufficient input and output validation (M4).** *Look for:* deep links, intents, URL schemes or web views that accept untrusted input; data from the server used without validation. *Prove it:* a malicious deep link or payload is rejected.
5. **Insecure communication (M5).** *Look for:* plain HTTP, disabled certificate validation, trust-all settings left from debugging. *Prove it:* a test or config check that cleartext traffic is blocked and certificates are validated.
6. **Inadequate privacy controls (M6).** *Look for:* collecting more personal data than needed, PII in logs, analytics or crash reports, missing consent. *Prove it:* a test that logs and analytics events contain no PII.
7. **Insufficient binary protections (M7).** *Look for:* sensitive logic or secrets that are only "hidden" in the binary, no integrity checks where the risk justifies them. *Prove it:* a review of what a decompiled build reveals; nothing sensitive is in it.
8. **Security misconfiguration (M8).** *Look for:* debuggable release builds, backups enabled for sensitive data, exported components that shouldn't be, excessive permissions. *Prove it:* a check of the release manifest or entitlements.
9. **Insecure data storage (M9).** *Look for:* tokens or personal data in plain preferences, files or databases instead of the platform's secure storage (Keychain, Keystore). *Prove it:* a test that the token is read from secure storage and not found in plain storage.
10. **Insufficient cryptography (M10).** *Look for:* home-made or outdated algorithms, hardcoded keys, keys not kept in the platform's secure hardware. *Prove it:* a review that only platform crypto APIs and stored keys are used.
