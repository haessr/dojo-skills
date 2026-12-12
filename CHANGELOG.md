# Changelog

## Unreleased

## 2.6.0 (2026-12-11)

- **New skill `roadmap`** (plugin version 2.6.0): turns a career goal into a dated, market-researched roadmap with real-problem projects, weekly pages with a Dojo session plan, publication in Notion or Docs, and maintenance commands (`verify`, `shift`, `extend`, `update`, `planb`). Registered in every skill's Dojo ecosystem list and in the hub's `route` examples. Docs: README section and example, GUIDE 5.11, website, plugin and marketplace descriptions.
- Docs: README section and GUIDE FAQ entry on which model to use with the Dojo (default mid-tier; strongest for `design`, `interview` and milestone reviews; small model only for quick refreshes).

## 2.5.0 (2026-11-28)

- **Security across the Dojo**: the other skills now use the security docs.
  - `debug`: a bug whose root cause is a security flaw is a security finding: the exploit test is the regression test, it checks the stack doc's row (or suggests `sensei security` to add it), and the user writes the Security findings log entry, linked from the Bug journal.
  - `design`: the design doc's security section starts from the project's Security section and stack docs, works out the project types if missing (never assuming a web app), lists categories with the test that proves each, checks the findings log, and adds new project rules to the Security section.
  - `hub`: the Dojo index lists the Security rules docs and the Security findings log; `status` flags stack docs not re-verified in 6 months; the retro asks for one Rule I'll follow from memory.
  - `belt`: proven, fixed and written-up findings are evidence for security subskills; a repeating category is a gap. The intake's security area is now by project type.
  - `refresh`: security refreshes use the project's types, the stack doc and the user's findings as recall items; `due` includes the log's rules.
- `sensei`: the security check now says explicitly that it applies only to work that produces or reviews software; non-technical topics get no security check, Security section or security docs. `spinoff` step 1b is skipped for projects with no software.
- Docs: README and GUIDE (security diagram, "across the Dojo" and "only for software", command tables, shared docs table, FAQ).

## 2.4.1 (2026-11-28)

- Descriptions (README, plugin README, `plugin.json`, marketplace, website) no longer state a fixed number of skills, so they stay true when skills are added or removed.

## 2.4.0 (2026-11-28)

- **Security findings log**: a new doc, one for all the user's projects, where the user writes an entry for each security finding they proved with a test and fixed (date, project, stack, project type, category, what failed and where, how it could be exploited, the test, the fix, and the **Rule I'll follow**). Repeated rules are promoted to a stack doc row or the project's Security section; entries go to the review queue.
- Lessons no longer live in the stack's **Security rules** doc, which now holds only the stack's rules; project-specific rules move to the project doc's **Security section** (formerly the Security line).
- `sensei` (session close, security check, spinoff template), `examples/dojo-deskly`, `interview` (mines the log for stories), `security-rules/README.md` and `stacks/rails.md` updated.
- Docs: README and GUIDE (coding-session diagram, shared docs, section 6, 5.4, UC23, signs it's working, FAQ).

## 2.3.1 (2026-11-28)

- `sensei spinoff`: new step 1b. Before writing a project mentor, it checks the plan's **Security** line (writing it if missing) and makes sure a **Security rules: <stack>** doc exists for each stack, creating any that's missing from the seed or official sources, and says which it found and which it created.
- Generated mentors copy the security docs rule in full (types, stack doc, create it if missing, fill missing rows, keep the Security line current), so they never depend on `sensei` being loaded.
- Docs: README and GUIDE (project mentors and section 6).

## 2.3.0 (2026-11-28)

- Security by **project type** as well as stack: the project's types decide what to check, the stack decides how. New `security-rules/types/`: web app (OWASP Top 10:2025), API (OWASP API Security Top 10 2023), mobile app (OWASP Mobile Top 10 2024 and MASVS), LLM features (OWASP Top 10 for LLM Applications 2026) and AI agents (OWASP Top 10 for Agentic Applications for 2026). Other types are built from the matching OWASP project or platform guidance; `sensei` never assumes a web app.
- `security-rules/` split into `types/` and `stacks/`, with a README. The Rails seed moved to `stacks/rails.md` (the old path points there) and gained rows for API-specific risks and AI agents.
- `sensei`: project docs get a **Security** line (types · stack docs); plans from a brief name the types; stack docs record the types they cover and fill missing rows before reporting.
- `examples/dojo-deskly`: types web app + API + LLM features (+ AI agents from month 5), and the new seed paths.
- Docs: README and GUIDE (security diagrams, shared docs, section 6, UC23 rewritten for a mobile app, FAQ), CONTRIBUTING, website.

## 2.2.0 (2026-11-28)

- `sensei`: a security check (section 8) with the same shape as the performance check: what fails, how it's exploited, how to prove it with a failing test, how to fix (built-ins first, verified links), how to confirm. Security smells are flagged proactively in one line while the user codes; exploitable findings are blockers and are never deferred. New `security` command; `check` runs it; spin-offs inherit it.
- Security is stack-neutral: the skills carry no stack's rules, only universal categories (OWASP). For each stack in use, `sensei` keeps a **Security rules: <stack>** doc in the Dojo index (versions, one row per category with the safe idiom, smell, test, built-in fix and verified link, scanners, project-specific rules, and lessons the user writes), shared across projects and re-checked on each major version or every 6 months.
- New `security-rules/rails.md`: the Rails seed for that doc. Other stacks are built from official docs and OWASP until a seed is contributed.
- Refactor timing in `sensei` and project mentors: silent while going for green; small refactors with their why at each Refactor step (the user names the smell first, at most 2); structural refactors to a **Refactor backlog** at the close (at most 3, with their trigger). New `refactor` and `refactor backlog` commands.
- `examples/dojo-deskly`: refactor timing with `docs/refactor-backlog.md`, the security check with Deskly's hot spots by month, and its rules read from the Security rules: Rails doc.
- Docs: README and GUIDE (commands, a coding-session diagram, the shared Security rules doc, UC23 and UC24, FAQ), CONTRIBUTING (security seeds), website.

## 2.1.4 (2026-11-28)

- Website: a one-page site in `docs/index.html`, published with GitHub Pages at https://haessr.github.io/dojo-skills/.

## 2.1.3 (2026-11-28)

- Docs: project mentors (`/dojo-<project>`) get their own command table in the README, and both README and GUIDE explain where to see a project's progress (`status` in the mentor, `sensei list`, `hub status`).

## 2.1.2 (2026-11-28)

- Docs synced with the current options: idea and learning stages in the flow diagrams, shared docs (Profile, Skill map, stages), project mentor progress tracking, resume examples, `park` in the quick start and routines, new FAQ entries (where things stand, continuing a session, per-project stack), consistent `/dojo:<name>` notation.
- `examples/dojo-deskly` keeps its Dojo index row current.

## 2.1.1 (2026-11-28)

- `sensei session [topic or #]`: continue a specific request; right after `list`, reply with a row number (or `resume`/`pause`/`drop <#>`). Resuming a stalled or paused request opens with a recap and warm-up questions; re-running `learn` on an open concept resumes it.
- GUIDE: UC22, picking up where you left off.

## 2.1.0 (2026-11-28)

- `spark ideas` and `spark park <idea>`: an idea pipeline with stages (Parked, Framing, Validating, Brief ready, Planned, Building, Shipped, Paused, Killed, Pivoted) kept in the Dojo index.
- `sensei list`: every learning request with its stage (Requested, Active, Stalled, Paused, Done, Spun off, Dropped) and progress.
- Stages update automatically across skills: plan from a brief → Planned, spinoff → Building, kill criterion → Killed; spin-off mentors keep their row current and mark Done/Shipped.
- `hub status` shows ideas, learning and other docs separately; the weekly retro includes a stalled check.

## 2.0.2 (2026-11-28)

- GUIDE: added `profile` to the hub commands, a section on profile, per-project stack, Stack equivalents and Skill map, and neutral wording for languages and stacks.

## 2.0.1 (2026-11-28)

- README: full command reference for every skill, sample sessions, what to expect and a typical week.

## 2.0.0 (2026-11-28)

**Breaking: new skill names.** In Claude Code every skill now runs as `/dojo:<name>` instead of `/dojo:dojo-<name>`; on claude.ai the zips keep a `dojo-` prefix.

| Before | Claude Code | claude.ai |
|---|---|---|
| `dojo` | `/dojo:hub` | `/dojo-hub` |
| `dojo-belt` | `/dojo:belt` | `/dojo-belt` |
| `dojo-spark` | `/dojo:spark` | `/dojo-spark` |
| `dojo-sensei` | `/dojo:sensei` | `/dojo-sensei` |
| `dojo-refresh` | `/dojo:refresh` | `/dojo-refresh` |
| `dojo-debug` | `/dojo:debug` | `/dojo-debug` |
| `dojo-fundamentals` | `/dojo:fundamentals` | `/dojo-fundamentals` |
| `dojo-read` | `/dojo:read` | `/dojo-read` |
| `dojo-design` | `/dojo:design` | `/dojo-design` |
| `dojo-teach` | `/dojo:teach` | `/dojo-teach` |
| `dojo-interview` | `/dojo:interview` | `/dojo-interview` |

- `scripts/install-claude-code.sh` now links the whole plugin into `~/.claude/skills/dojo` (a skills-directory plugin), so a clone install and a marketplace install use the same `/dojo:<name>` commands. It removes the per-skill links left by 1.3.1.
- `scripts/build-zips.sh` renames each skill to `dojo-<name>` and rewrites its command references for claude.ai.
- Project mentors created with `spinoff` keep the `dojo-<project>` name.

## 1.3.1 (2026-11-28)

- `scripts/install-claude-code.sh`: installs the skills as personal (or project) skills in Claude Code, so they run without the plugin prefix (`/dojo`, `/dojo-sensei`...). Symlinks by default, so `git pull` updates them.

## 1.3.0 (2026-11-28)

- Per-project stack: the stack in the request or in a plan, brief or project doc (its **Stack** line) wins over the Profile for that work only.
- Learning a new stack: treated as new (white belt unless verified), with the Profile's stack as a bridge for comparisons and false friends.
- `dojo-spark` asks which stack each MVP uses and records it in the brief.

## 1.2.1 (2026-11-28)

- Global wording: removed author-specific language and location references from the skills, README and guide; defaults are now described as defaults, and the Profile sets languages, stack and market.

## 1.2.0 (2026-11-28)

- Stack-neutral: every skill now has a **Stack equivalents** table (Rails, Django, Laravel, Node, Spring Boot, Go, .NET) for tests, eager loading, query counts, jobs, caching, realtime, debugging, the standard library for build-your-own-X, source code to read, and deploy.
- `dojo-fundamentals` builds with the user's language standard library (Ruby stays as the example); `dojo-sensei`, `dojo-debug` and `dojo-read` point to the table for other stacks.

## 1.1.0 (2026-11-28)

- New skill `dojo-belt`: an intake exam that maps domains and technologies with belts per area, checks self-assessment against evidence, ranks gaps versus the target role, promotes only with evidence, and compares the Baseline with now.
- Every dojo reads the Skill map to personalize (skip what's solid, aim at gaps) and logs evidence of progress in it.
- The hub suggests `/dojo-belt intake` after the profile and shows the comparison in the monthly retro.

## 1.0.0 (2026-11-28)

- First public release: 10 skills (`dojo`, `dojo-spark`, `dojo-sensei`, `dojo-refresh`, `dojo-debug`, `dojo-fundamentals`, `dojo-read`, `dojo-design`, `dojo-teach`, `dojo-interview`).
- Configurable profile (`/dojo profile`): learning and native languages, stack, career goal, market.
- Example project mentor: `examples/dojo-deskly`.
- Claude Code plugin marketplace and per-skill zips for claude.ai.
