# Project type: Web app

Server-rendered or single-page apps that users reach through a browser.

Standard: [OWASP Top 10:2025](https://owasp.org/Top10/2025/), plus the [OWASP Cheat Sheet Series](https://cheatsheetseries.owasp.org) for how-to detail.
Applies when: the project serves pages, forms or a front end to browsers. Add [API](api.md) if it also exposes an API, and [LLM features](llm-features.md) or [AI agents](ai-agents.md) if it uses models.

Each category below is stack-neutral. Its smells, tests and fixes for your technology live in your **Security rules: <stack>** doc.

## Categories

1. **Broken access control and tenant isolation** (A01). *Look for:* records loaded without scoping to the current user or tenant (IDOR), missing role checks, admin actions reachable by anyone, and server-side requests to user-supplied URLs (SSRF, part of A01 in 2025). *Prove it:* a request as another tenant's user expecting a 404; a request to an internal address expecting a refusal.
2. **Security misconfiguration** (A02). *Look for:* debug output in production, default credentials, missing security headers, a weak or absent Content Security Policy, overly permissive CORS. *Prove it:* a test or check against the production config.
3. **Software supply chain failures** (A03). *Look for:* known-vulnerable or unmaintained dependencies, unpinned versions, scanners skipped in CI. *Prove it:* a dependency audit that fails CI.
4. **Cryptographic failures** (A04). *Look for:* sensitive data unencrypted at rest, no TLS, home-made crypto, secrets in code or the repo, weak password hashing. *Prove it:* a test that the stored value isn't plain text; a secrets scan.
5. **Injection, including XSS** (A05). *Look for:* SQL, shell or query strings built from user input; user content rendered without escaping, in templates or in front-end code that writes HTML; links built from user-supplied URLs. *Prove it:* a payload (`' OR 1=1 --`, `<script>`, `javascript:`) expecting no effect.
6. **Insecure design** (A06). *Look for:* business flows with no limits (unlimited invites, coupon reuse), missing threat model for risky features. *Prove it:* a test of the abuse case ("the 11th invite in an hour is refused").
7. **Authentication failures** (A07). *Look for:* hand-rolled password handling, no rate limiting on login or password reset, non-constant-time token comparison, tokens that never expire, user enumeration, sessions not renewed on login, CSRF protection off or state-changing `GET` routes. *Prove it:* the 11th attempt is refused; an expired token fails; both login errors read the same.
8. **Integrity of data and updates.** *Look for:* webhooks without signature verification, missing idempotency (replays), deserializing untrusted data, uploads without content-type or size validation or served from the app's own origin. *Prove it:* a bad signature returns 401; the same event twice has one effect; a disguised `.html` upload is rejected.
9. **Security logging and alerting failures** (A09). *Look for:* no log of logins, permission failures or admin actions; PII or tokens written to logs. *Prove it:* a test that a failed login is logged and that a token in a request is filtered.
10. **Mishandling of exceptional conditions** (A10). *Look for:* errors that leak stack traces or data, failing open (an exception that skips an authorization check), unhandled timeouts. *Prove it:* a test that forces the error and expects a safe, closed response.
