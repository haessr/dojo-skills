# Project type: LLM features

An application that calls a language model as a component: classification, summaries, suggested replies, RAG search, structured extraction.

Standard: [OWASP Top 10 for LLM Applications](https://genai.owasp.org/llm-top-10/) (2026 edition, released August 2026). When the model gets tools, memory and the power to act, add [AI agents](ai-agents.md).
Applies when: any part of the product sends user or document content to a model, or uses its output.

Each category below is stack-neutral. Its smells, tests and fixes for your technology live in your **Security rules: <stack>** doc.

## Categories

1. **Prompt injection.** *Look for:* user or document text concatenated into the instructions; retrieved content treated as trusted. *Prove it:* a test with a malicious input ("ignore previous instructions and…") and a fake model client, expecting the app's policy to hold.
2. **Sensitive information disclosure.** *Look for:* secrets, PII or another tenant's data in prompts, context or responses. *Prove it:* a test that the prompt built for tenant B contains nothing from tenant A and no secrets.
3. **Excessive agency.** *Look for:* the model's output triggering actions directly, with more permissions than the feature needs. *Prove it:* a test that a model response alone can't perform a risky action without validation or confirmation.
4. **Supply chain.** *Look for:* unvetted third-party models, adapters, datasets or model SDKs. *Prove it:* a pinned, reviewed list of models and libraries.
5. **Data and model poisoning.** *Look for:* untrusted data feeding fine-tuning, embeddings or the knowledge base without review. *Prove it:* a test that only approved sources are indexed.
6. **Hidden context exposure** (formerly system prompt leakage). *Look for:* system prompts, tool schemas or policies that would cause harm if revealed, or that hold secrets. *Prove it:* a test that the hidden context holds no secrets, and that the app doesn't rely on keeping it hidden.
7. **Vector and embedding weaknesses.** *Look for:* RAG retrieval not filtered by tenant or permission, embeddings of data the user can't see. *Prove it:* a retrieval test that tenant B's query never returns tenant A's documents.
8. **Misinformation.** *Look for:* model output shown as fact without sources or review where it matters. *Prove it:* an eval that answers cite their sources, and a check of the UI's labeling.
9. **Unbounded consumption.** *Look for:* no limit on tokens, requests or cost per user or per call. *Prove it:* a test that oversized input or the N+1th call in the window is refused.
10. **Improper output handling.** *Look for:* model output rendered as HTML, run as code or SQL, or passed to another system without validation or escaping. *Prove it:* a model response with `<script>` or invalid JSON is escaped or rejected.
