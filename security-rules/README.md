# Security rules: project types × stacks

The Dojo skills carry no security checklist of their own. `/dojo:sensei` (and every project mentor) builds the security check of each project from two layers kept here:

| Layer | Answers | Where | Used as |
|---|---|---|---|
| **Project type** | *What can go wrong in this kind of software?* The risk categories, from the standard that fits (a web app, an API, a mobile app, LLM features, AI agents…). | [`types/`](types/) | Reference, read straight from this repo. A project can have several types. |
| **Stack** | *How does each risk look, get proved and get fixed in this technology?* One row per category: safe idiom, smell, test that proves it, built-in fix, verified link. | [`stacks/`](stacks/) | Seed for your own **Security rules: <stack>** doc in the Dojo index, shared by every project on that stack, where you add project rules and your Lessons. |

```
  project doc ── Security: types = web app + API + LLM features · stack docs = Rails
        │
        ├─► types/web-app.md ─┐
        ├─► types/api.md ─────┼─► the categories to check   (what can go wrong)
        └─► types/llm-features.md ┘
                                        × 
        Security rules: Rails doc ◄── stacks/rails.md seed  (how it looks, is proved and is fixed in Rails)
                                        │
                                        ▼
        check · security · one-line ⚠ alerts while you code → finding → failing test → your fix → Lessons
```

## How sensei picks them

1. **Project types:** from the request, plan, brief, project doc or repo (e.g. a Rails app with a JSON API and an LLM feature is *web app + API + LLM features*). The project doc gets a **Security** line naming its types and stack docs.
2. **Categories:** from each type's file here. A type with no file yet (a CLI tool, a library or gem, a desktop app, a data pipeline, IoT…) is built from the most relevant OWASP project or the platform's official security guidance, with every source opened first.
3. **Stack rows:** from your Security rules: <stack> doc. It's created from the seed in `stacks/` when there is one, or built from the stack's official security docs. A category from one of your project's types with no row yet gets one, from verified sources, before anything is reported.

## Seeds today

| Project types | Stacks |
|---|---|
| [Web app](types/web-app.md) · [API](types/api.md) · [Mobile app](types/mobile-app.md) · [LLM features](types/llm-features.md) · [AI agents](types/ai-agents.md) | [Rails](stacks/rails.md) (rows for web app, API, LLM features and AI agents) |

## Contributing a seed

- **A project type:** one file in `types/` with the standard it follows (verified links, edition and year), *Applies when*, and one section per category with *What to look for* and *How to prove it* in stack-neutral words.
- **A stack:** one file in `stacks/` with a Stack line (versions), the types it covers, one row per category of those types (safe idiom, smell, prove it, built-in fix), a scanners table, sources, and empty *Project-specific rules* and *Lessons* sections. Follow [`stacks/rails.md`](stacks/rails.md).
- Only links you opened. Re-check sources when the standard or the stack's major version changes.
