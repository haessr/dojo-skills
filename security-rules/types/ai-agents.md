# Project type: AI agents

A model that acts: it plans, calls tools, keeps memory between steps or sessions, and works with delegated authority (including MCP servers and multi-agent setups).

Standard: [OWASP Top 10 for Agentic Applications for 2026](https://genai.owasp.org/resource/owasp-top-10-for-agentic-applications-for-2026/) (released December 2025). Always combine with [LLM features](llm-features.md).
Applies when: the model can take actions or call tools, not only produce text.

Each category below is stack-neutral. Its smells, tests and fixes for your technology live in your **Security rules: <stack>** doc. Check the standard itself for the full, current list and numbering.

## Categories

1. **Agent goal hijack.** *Look for:* content the agent reads (tickets, emails, web pages, documents) able to change its goal or plan. *Prove it:* a test with a malicious input and a fake model client, expecting the agent to stay on its task and policy.
2. **Tool misuse and exploitation.** *Look for:* tools broader than the task needs (a generic "run SQL" or "HTTP request" tool), tool arguments taken from the model without validation. *Prove it:* a test that a tool call with out-of-policy arguments is refused.
3. **Identity and privilege abuse.** *Look for:* the agent acting with more authority than the user who triggered it, shared service credentials, actions outside the user's tenant. *Prove it:* a test that the agent can't act outside the triggering user's organization and role.
4. **Supply chain.** *Look for:* unvetted tools, plugins, MCP servers or agent frameworks. *Prove it:* a reviewed, pinned list of tools and servers.
5. **Memory and context poisoning.** *Look for:* long-term memory or shared context that untrusted content can write to. *Prove it:* a test that untrusted input can't change stored instructions.
6. **Insecure agent-to-agent communication.** *Look for:* agents trusting messages from other agents without authentication or validation. *Prove it:* a forged message is rejected.
7. **Rogue or runaway behavior.** *Look for:* no step limit, no budget, no kill switch, no human confirmation for risky or irreversible actions, no audit log. *Prove it:* a test that the agent stops at the step limit and asks before a risky action.
