# Project type: API

REST, GraphQL or RPC endpoints consumed by front ends, mobile apps, partners or other services.

Standard: [OWASP API Security Top 10 2023](https://owasp.org/www-project-api-security/), plus the [OWASP Cheat Sheet Series](https://cheatsheetseries.owasp.org).
Applies when: the project exposes endpoints that another program calls. Usually combined with [Web app](web-app.md) or [Mobile app](mobile-app.md).

Each category below is stack-neutral. Its smells, tests and fixes for your technology live in your **Security rules: <stack>** doc.

## Categories

1. **Broken object level authorization (API1).** *Look for:* an endpoint that takes an object id and doesn't check the caller may access that object. *Prove it:* a request with another tenant's id expecting a 404.
2. **Broken authentication (API2).** *Look for:* tokens that never expire or aren't revoked, API keys in URLs, no rate limit on token endpoints, weak token validation. *Prove it:* an expired or revoked token gets a 401.
3. **Broken object property level authorization (API3).** *Look for:* responses that serialize whole records (exposing internal or other users' fields), and requests that can set fields the caller shouldn't (mass assignment). *Prove it:* a test that the response has only the allowed fields; a request setting `role` that's ignored.
4. **Unrestricted resource consumption (API4).** *Look for:* no pagination limit, no rate limiting, unbounded uploads or query depth, expensive calls (LLM, email, SMS) per request with no cap. *Prove it:* `per_page=100000` is capped; the 101st request in the window gets a 429.
5. **Broken function level authorization (API5).** *Look for:* admin or internal endpoints reachable by a normal token, authorization checked only in the UI. *Prove it:* a normal user's token on an admin endpoint gets a 403.
6. **Unrestricted access to sensitive business flows (API6).** *Look for:* flows that can be automated at scale (sign-ups, purchases, invites, votes) with no anti-automation. *Prove it:* a test of the abuse case with a limit.
7. **Server-side request forgery (API7).** *Look for:* the server fetching a URL the client supplies (webhook targets, imports, previews) without an allowlist or timeouts. *Prove it:* a request to an internal address is refused.
8. **Security misconfiguration (API8).** *Look for:* permissive CORS, verbose errors, missing TLS, unnecessary HTTP methods enabled. *Prove it:* a config or request test.
9. **Improper inventory management (API9).** *Look for:* old API versions or debug endpoints still live, undocumented endpoints, no owner. *Prove it:* a route listing reviewed against the documented API; retired versions return 410 or 404.
10. **Unsafe consumption of APIs (API10).** *Look for:* trusting third-party API responses without validation, following their redirects blindly, no timeouts. *Prove it:* a fake third-party response with bad data is rejected; a timeout is handled.
