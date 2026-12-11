# The Dojo: User Guide

A personal ecosystem of skills for learning and building projects **by doing, with a guide at your side**. The guide never does the work for you, because fundamentals matter more than ever.

> In a dojo, you practice and the sensei corrects. You write the code, the tests and the text. The skills ask, hint, review and point you to verified sources.

---

## Contents

1. Philosophy and shared rules
2. Install and set up
3. The map: the skills
4. How a project flows through the Dojo
5. Skill by skill
   - 5.1 `hub`: the hub
   - 5.1b `belt`: your skill map
   - 5.2 `spark`: idea to MVP brief
   - 5.3 `sensei`: mentor for any topic
   - 5.4 Project mentors (spin-offs)
   - 5.4b `refresh`: do I still remember it?
   - 5.5 `debug`: debugging coach
   - 5.6 `fundamentals`: build your own X
   - 5.7 `read`: code reading
   - 5.8 `design`: design docs and system design
   - 5.9 `teach`: learn by teaching
   - 5.10 `interview`: interviews and job search
   - 5.11 `roadmap`: career roadmaps
6. Shared concepts for technical work
7. Use cases, step by step
8. What to expect (and what not to)
9. Routines: a week and a month
10. FAQ

---

## 1. Philosophy and shared rules

Every dojo skill follows the same rules:

| Rule | What it means for you |
|---|---|
| **You do the work** | You write code, tests, designs, stories and posts. The skill doesn't. |
| **Evidence first** | A test, a question or a criterion comes before the work. You try before you're taught. |
| **Your learning language** | Everything runs in the learning language from your profile (English by default). You can write in your native language when stuck; it answers in the learning language and shows up to 3 natural phrasings at the end. |
| **Verified links only** | Every resource or code link is opened before it's given to you. |
| **Docs are memory** | Plans, briefs and logs live in docs, so you can start a new chat every session. |
| **Explicit handoffs** | When you need another dojo, the skill tells you which one and the exact command. |

### Shared docs

| Doc | Created by | What it holds |
|---|---|---|
| **Dojo index** | Any dojo, the first time it's needed | Your **Profile** and **Goals**; one row per idea, plan, learn, project, design doc or log (skill, type, link, **stage**, progress, last session, next step); and your weekly **Retros**. `/dojo:spark ideas`, `/dojo:sensei list` and `/dojo:hub status` read it. |
| **Skill map** | `/dojo:belt intake` | Belts per area, targets for your role, strengths and gaps, the Evidence log, and dated snapshots starting with your **Baseline**. |
| **Learning log** | `/dojo:sensei learn` (first time) | One-off concepts, their review queue, and the **Bug journal** when there's no project doc. |
| **Plan docs** | `/dojo:sensei plan` | Weekly checklist, review queue, glossary, decisions log, session log, and for technical plans a **Refactor backlog**. |
| **Security rules: <stack>** | `/dojo:sensei`, at the first security check on a stack (or at `spinoff`) | One per stack, shared by every project on it, with only the stack's rules: versions, the project types it covers, one row per security category of those types (safe idiom, smell, test that proves it, built-in fix, verified link) and scanners. Seeded from [`security-rules/stacks/`](../security-rules/stacks/) when there's a seed (today: Rails). The categories come from the project's **types** in [`security-rules/types/`](../security-rules/types/). |
| **Security findings log** | `/dojo:sensei`, `/dojo:debug` or a project mentor, at your first proven finding | One doc for all your projects: one entry per finding you proved with a test and fixed (date, project, stack, type, category, what failed and where, how it could be exploited, the test, the fix, the **Rule I'll follow**). **You write each entry.** Repeated rules are promoted to a stack doc row or a project's Security section; entries feed your review queue and your interview stories. |
| **Security section** (in each project doc) | `/dojo:sensei plan` or `spinoff` | The project's types, its stack docs, and its project-specific security rules. |
| **MVP briefs** | `spark` | Problem, competitors, validation, scope, metrics, technical shape, handoff. |
| **Design docs** | `/dojo:design doc` | Requirements, options, chosen design, failure modes, rollout. |
| **Story bank** | `/dojo:interview stories` | Your 8 to 10 STAR stories for interviews. |

---

## 2. Install and set up

**Install** (see the [README](../README.md#install) for details; to build the claude.ai zips yourself, run `./scripts/build-zips.sh`):
- **Claude Code:** `claude plugin marketplace add haessr/dojo-skills` then `claude plugin install dojo@dojo-skills`, or clone the repo and run `./scripts/install-claude-code.sh`. Commands run as `/dojo:<name>`, exactly as this guide writes them.
- **claude.ai:** upload the skill zips from the latest release in **Customize > Skills**. There, the same commands use a dash: `/dojo-hub`, `/dojo-sensei`...

**Set up:**
1. **Set your profile:**
   ```
   /dojo:hub profile
   ```
   Native language, the language you want to learn and work in, language coaching on or off, stack and preferences, experience level, career goal, target market, weekly hours and time zone. Every dojo reads it first, and adapts its examples (written for Ruby on Rails and English) to you.
2. **Open the hub:**
   ```
   /dojo:hub
   ```
   It creates the Dojo index if it's missing. Add your 1 to 3 big goals, for example "Senior backend role at a remote company by Q3 2027".
3. **Map what you know:**
   ```
   /dojo:belt intake
   ```
   45 to 60 minutes, once (it can be split). It saves your **Baseline**.
4. **Optional:** `/dojo:hub schedule` creates a weekly scheduled task that runs your retro.

## 3. The map: the skills

| Skill | Role | Use it when... |
|---|---|---|
| `hub` | Hub and weekly retro | You don't know what to do today, want the status of everything, or it's retro day |
| `belt` | Grading master | You want an honest map of what you know, your gaps versus a target role, or to see your progress since you started |
| `spark` | Product sparring partner | You have a raw idea and want a small, validated MVP |
| `sensei` | Mentor for any topic | You want to learn a concept, a topic, or plan a build from a brief |
| `refresh` | Examiner and refresher | You want to check if you still remember a topic, and refresh only the weak points |
| `dojo-<project>` | Project mentor (spin-off) | You're working on a project created with `spinoff` |
| `debug` | Debugging coach | You're stuck on a bug |
| `fundamentals` | Build your own X | You want to understand what's under a framework |
| `read` | Code-reading coach | You want to learn from a real codebase |
| `design` | Design coach | You're about to build something big, or practicing system design |
| `teach` | Learn-by-teaching coach | You want to write a post, README or talk about what you learned |
| `interview` | Interview coach | You're preparing for interviews, a CV or a negotiation |
| `roadmap` | Roadmap architect | You want a dated, researched plan for a career goal, or to shift, extend or review one |

`spark` is the only skill that **contributes ideas** freely (brainstorming). Every other skill suggests, asks and hints, but you decide and you do.

---

## 4. How a project flows through the Dojo

```
  first time:  /dojo:hub profile ──► /dojo:belt intake (Baseline)
                                │
  every day:   /dojo:hub  ── today · status · retro ── routes you
                                │
  idea ─► /dojo:spark ─► brief ─► /dojo:sensei plan ─► /dojo:sensei spinoff ─► /dojo-<project> next
  (💡 Parked → 🔍 Framing → 🧪 Validating → 📄 Brief ready → 📋 Planned → 🔨 Building → 🚀 Shipped)
                                                                                      │
        side dojos when the work calls for them:                                      │
        /dojo:design   /dojo:debug   /dojo:fundamentals   /dojo:read   /dojo:sensei learn   /dojo:refresh
                                                                                      │
        write it up and tell the story:   /dojo:teach ─► /dojo:interview              │
                                                                                      │
        see your progress:   /dojo:sensei list · /dojo:spark ideas · /dojo:belt compare

        security:    project types (security-rules/types/) × Security rules: <stack> doc (security-rules/stacks/)
```

Inside each coding session, refactors and security follow the TDD rhythm:

```
  inside a coding session (sensei and project mentors)

  test list ─► Red ─► Green ─► Refactor ─► next test … ─► close
               └── silent ──┘     │                          ├─ Refactor backlog: ≤ 3 structural refactors, each with its why
          no refactor talk;       ├─ "What bothers you?"     ├─ Security findings log: if you fixed a finding, you write its entry
          ⚠ one-line security     └─ ≤ 2 small refactors     └─ ticks, decisions, the next first test
            alerts only              by name, with their why

  what to check  = the project's types   ◄── security-rules/types/  web app · API · mobile app · LLM features · AI agents
                                              (other types: built from the matching OWASP project or platform guidance)
         ×
  how, in your stack = Security rules: <stack> doc ◄── security-rules/stacks/<stack>.md seed (today: Rails)
                                              (or built from the official docs + OWASP, every link opened)
                                              one per stack, shared by every project on it
         │
         ├─► check · security · the one-line alerts scan the rows for the project's types
         └─► also used by: debug (a security bug → findings log entry) · design (Security section)
                           hub (index, retro) · belt (findings as evidence) · refresh (rules as re-tests)
  only for software: a non-technical topic (French, marketing…) gets no security check
```

The core path is **spark → sensei → project mentor**. Each idea and each learning request moves through **stages** kept in the Dojo index, and they update on their own as you go (a plan from a brief marks the idea Planned, a spin-off marks it Building, a kill criterion marks it Killed). `refresh` keeps what you already learned alive, and `belt` measures it. The other skills are "side dojos" you visit when the work calls for them; their output (decisions, bug journal, posts, belt promotions) feeds your interview material.

---

## 5. Skill by skill

### 5.1 `hub`: the hub

**Start:** `/dojo:hub` (same as `/dojo:hub today`)

| Command | What it does | Time |
|---|---|---|
| `profile` | Create or edit your profile: languages, language coaching, stack, experience, goal, market, hours, time zone. `profile edit <field>` changes one field | 2 min |
| `today` | Asks your time and energy, then recommends **one** thing plus one alternative, with the exact command | 2 min |
| `status` | Ideas pipeline, learning and projects (stage, progress, next step), and other docs; stalled items flagged | 2 min |
| `retro` | Weekly retro: evidence, 3 questions, interleaved review across plans, language check, seniority signals (incl. a Rule I'll follow from the Security findings log), stalled check, keep/change/stop, top 3 for next week | 20 to 30 min |
| `route <need>` | Tells you which dojo and command fit a need in plain words | 1 min |
| `index` | Shows and fixes the Dojo index | 5 min |
| `catchup` | After a break: short status, 5 key review items, a small restart task per plan | 10 min |
| `schedule` | Creates a weekly scheduled task for the retro, if you agree | 2 min |

**Example:**
```
/dojo:hub
> How much time do you have today, and how's your energy?
45 minutes, medium
> Best use: /dojo-deskly next (your project mentor). Deskly hasn't moved in 6 days and month 2's
> race-condition test is the next step. Alternative: /dojo:sensei review (12 items due).
```

### 5.1b `belt`: your skill map

**Use it when:** you start with the Dojo, you want an honest picture of what you know versus a target role, or you want to see how far you've come.

**Belts** (by observable criteria, never feelings):

| Belt | You can show that you... |
|---|---|
| ⚪ White | have never used it |
| 🟡 Yellow | followed a tutorial with it |
| 🟢 Green | built something real with help |
| 🔵 Blue | build with it on your own, test it, fix common problems |
| 🟤 Brown | handle edge cases and production issues, and explain the trade-offs |
| ⚫ Black | design with it at scale, review others and teach it |

Self-ratings stay **[claimed]** until verified. **Rusty** marks a verified skill that failed two refresh re-tests in a row.

**Intake flow (`/dojo:belt intake`):** interview (target role, experience, stack history, what you really built, strengths and weaknesses you believe you have) → area map with subskills for your goal → quick self-assessment with confidence → adaptive verification (questions and small exercises on your strongest claims, your named weaknesses and the areas your target needs most) → **calibration** (where you over- or underestimate yourself) → target belts per area, optionally grounded in real job posts → Skill map doc with strengths, gaps and a path of exact commands → **Baseline** snapshot.

| Command | What it does |
|---|---|
| `intake` | The full entry exam; saves the Baseline |
| `map` | Current belts vs targets, rusty flags, changes since the last snapshot |
| `update` | Proposes promotions from the Evidence log and the proven findings in your Security findings log, one belt at a time, each confirmed with a short check |
| `evidence <text>` | Log evidence by hand ("deployed with Kamal and did a real rollback") |
| `grading` | The belt exam every 2 to 3 months; saves a new snapshot |
| `compare` | Baseline (or any two snapshots) vs now: table, chart, narrative, and lines to reuse in interviews |
| `gaps` | Gaps versus targets, ranked, each with the next command |
| `area <name>` | A deep assessment of one area |
| `targets` | Show or change the target role and belts |

**How it personalizes the rest:** every dojo reads your belts. Sensei keeps solid areas to a quick check and spends its pretest on [claimed] or rusty skills; refresh logs passed and failed re-tests as evidence; interview practices your biggest gaps first and uses `compare` lines in stories; the hub prioritizes work that closes gaps and shows the comparison in the monthly retro.

### 5.2 `spark`: idea to MVP brief

**Start:** `/dojo:spark idea <your idea>`

**Flow:** capture → frame the problem → diverge (6 to 8 angles) → converge (scoring table) → reality check (verified competitors, demand, regulation) → validate (riskiest assumptions, interview script, kill criteria) → scope (one core loop, MoSCoW, time check) → success metrics and Given / When / Then criteria → technical shape → brief and handoff.

| Command | What it does |
|---|---|
| `idea <text>` | Full flow |
| `diverge` | More angles |
| `challenge` | Devil's advocate |
| `compete` | Verified competitor and demand research |
| `validate` | Assumptions, tests, interview script, kill criteria |
| `scope` | Core loop, story map, MoSCoW, time check |
| `brief` | Write or update the brief doc |
| `handoff` | The handoff block and the exact `sensei` command |
| `update <findings>` | After interviews: go, sharpen or pivot |
| `ideas` | The idea pipeline by stage: Parked, Framing, Validating, Brief ready, Planned, Building, Shipped, Paused, Killed, Pivoted |
| `park <idea>` | Save an idea in one line, without the flow |

**Output:** an MVP brief doc that ends with:
```
/dojo:sensei plan <MVP>, using the brief at <link>
```

### 5.3 `sensei`: mentor for any topic

**Modes:**

| Mode | Command | Size | Output |
|---|---|---|---|
| 0. Focused deep dive | `learn <concept>` | 1 to 3 sessions | Micro-deliverable + Learning log entry |
| 1. Topic plan | `plan <topic>` | Weeks | Plan doc + deliverable project |
| 1b. Plan from a brief | `plan <MVP>, using the brief at <link>` | Weeks | Build-and-learn plan with a skill-gap map |
| 2. Sessions | `session` / `next` | 60 to 120 min | Progress in the plan doc |
| 3. Spin-off | `spinoff <project>` | Once | A dedicated `dojo-<project>` skill |

**Session loop:** locate → spaced review → prior attempt → concept → practice with fading → apply to the project (TDD cycles: silent while going for green, small refactors with their why at each Refactor step) → expert review → break it on purpose → close (Feynman explanation in your learning language, interview question, language coaching, Refactor backlog, ticks, next step).

**Other commands:** `list` (every learning request with its stage: Requested, Active, Stalled, Paused, Done, Spun off, Dropped; reply with a row number to continue it, see UC22), `session [topic or #]`, `review`, `exam`, `hint`, `check`, `resources <concept>`, `status`, `adjust`, `interview` (quick mock), `tests`, `simplify`, `patterns`, `yours`, `refactor` (and `refactor backlog`), `perf`, `security`, `tradeoffs`.

**How it adapts:** software (TDD, senior review), languages (CEFR, output from day 1), marketing (real metrics, small experiments), trading (risk first, paper trading, no trade advice), new domains like logistics or health (glossary, metrics, regulation, practitioner talk; no medical advice).

### 5.4 Project mentors (spin-offs)

**Start:** `/dojo-<project> next`. See [`examples/dojo-deskly`](../examples/dojo-deskly/SKILL.md) for a real example (Deskly, an AI helpdesk in Rails), and create your own with `/dojo:sensei spinoff <project>`.

They know the project's milestone map, acceptance criteria, resource library and rules by heart. Sources of truth: the plan doc and the repo, with tests run before any opinion on progress.

**Security docs at spin-off time:** before writing the mentor, `spinoff` checks the plan's **Security** section (types · stack docs · project rules) and writes it if it's missing, then makes sure a **Security rules: <stack>** doc exists for each stack, creating any missing one from the seed in [`security-rules/stacks/`](../security-rules/stacks/) or from official sources. It tells you in one line which it found and which it created. The mentor carries the full rule too, so if a doc goes missing later, or the project adds a stack or a type (say, a mobile client), it creates the doc and updates the Security section itself.

| Command | What it does |
|---|---|
| `next` | Next session |
| `status` | Progress by month and lane |
| `check` | Senior PR review of your `git diff` |
| `hint` | Next hint level |
| `exam` | 5 interview questions on ticked items |
| `interview` | Quick senior mock on the project |
| `incident` | Break-and-diagnose exercise |
| `resources <topic>` | Best resources with exact chapters |
| `tests` | Guided test design |
| `simplify` / `patterns` / `yours` / `refactor` / `perf` / `security` / `tradeoffs` | Senior criteria (see section 6) |

Every session ends with up to 3 language corrections (if coaching is on), a commit message suggestion, doc ticks only for what's done, tested and explained, an entry in `docs/decisions.md`, up to 3 structural refactors in `docs/refactor-backlog.md`, and the first test for next time.

**Progress tracking:** each mentor keeps its project's row in the Dojo index current (▶ Active, 🐢 Stalled after 14 days without a session, ✅ Done when the deliverable meets its criteria), so it shows up in `/dojo:sensei list` and `/dojo:hub status`. When it's done, it marks the original idea 🚀 Shipped once you confirm.

**Where to see a project's progress:**

| Command | What it shows about the project |
|---|---|
| `/dojo-<project> status` | The detail: progress by milestone (or month) and lane, ticked items, what's next |
| `/dojo:sensei list` | The project as one row among your plans and `learn` requests, with its stage and progress |
| `/dojo:hub status` | The same row, in the "Learning and projects" table, next to your ideas and other docs |

A project mentor has no `list` of its own because it mentors a single project: `status` is its progress view, and `sensei list` and `hub status` are the views across everything.

### 5.4b `refresh`: do I still remember it?

**Use it when:** you learned something a while ago (inside or outside the Dojo) and want to know what's still there, before an interview, a milestone that builds on it, or just to keep it alive. It works for big topics (SQL, Docker, system design) and specific concepts (Facade, isolation levels, a grammar rule).

**Start:** `/dojo:refresh refresh SQL` or `/dojo:refresh quick Facade pattern`

**Flow:**
1. **Scope:** topic, how long ago, why now, time available. It looks for your related plan or Learning log first.
2. **Map:** 5 to 8 subtopics (big topic) or facets (concept). You can add or drop some.
3. **Diagnose:** one question at a time, adaptive, with your confidence from 1 to 5. Free recall, small exercises you solve, why-questions, spot-the-bug, transfer. No multiple choice to start.
4. **Retention map:** each subtopic marked Solid, Shaky or Forgotten, with **high-confidence errors in bold** (the most dangerous gaps).
5. **Refresh only the weak points:** a new angle, a worked example with gaps, a fresh exercise, and a re-test until you get it right without help.
6. **Schedule:** refreshed points come back in 1, 3 and 7 days; solid ones in 30 days.
7. **Close:** you explain the weakest point in your learning language, from memory.

If most of the map is Forgotten, it tells you honestly and suggests `/dojo:sensei plan` or `learn` instead.

| Command | What it does |
|---|---|
| `refresh <topic>` | Full flow: map, diagnose, report, refresh, schedule |
| `quick <topic>` | 10-minute check: 5 items and the retention map |
| `again <topic>` | Re-test only what's due, with new questions |
| `drill <subtopic>` | Refresh one weak area directly |
| `due` | Everything due across plans, the Learning log and the Security findings log's rules, interleaved |
| `map <topic>` | Only the topic map |
| `history` | Past retention maps for a topic, to see the trend |

**`refresh` vs `/dojo:sensei review` / `exam`:** use `review` and `exam` inside an active plan, day to day. Use `refresh` for any topic, especially old ones or ones learned outside the Dojo, when you want a diagnosis first.

### 5.5 `debug`: debugging coach

**Start:** `/dojo:debug bug <description>`

**Flow:** capture (expected vs actual, repro, what changed, exact backtrace) → **you** read the error → reproduce, ideally as a failing test → 2 or 3 hypotheses with predictions → one-variable experiments → binary search → root cause (5 whys) → fix with TDD → prevent (regression test, guard) → explain it like in a standup → Bug journal entry.

| Command | What it does |
|---|---|
| `bug <description>` | Full flow |
| `trace` | Read a backtrace or log line by line |
| `hypotheses` | Only the hypotheses step |
| `duck` | Rubber duck: short questions only |
| `bisect` | Guided `git bisect` |
| `postmortem` | Blameless postmortem you write |
| `journal` | Patterns in your bugs and what to study next |

**Debugging hints:** 1. which layer → 2. which experiment or tool → 3. which file or method → 4. the cause explained (only if you ask after trying; you still write the fix).

**Exception:** a real production incident switches it to mitigation first, with faster hints, and the learning moves to a postmortem.

### 5.6 `fundamentals`: build your own X

**Start:** `/dojo:fundamentals menu`, then `/dojo:fundamentals start <project>`

**Rules:** your language's standard library only (a database driver is the one exception), TDD with your stack's test runner, 4 to 6 milestones, real specs instead of tutorials.

**Menu highlights** (Ruby and Rails names; for other stacks, each build maps to its equivalents): HTTP server on `TCPSocket` (Puma, Rack) · middleware and router (Rails routing) · mini test framework (Minitest) · template engine (Action View) · signed cookies with HMAC (`MessageVerifier`) · mini ORM (Active Record) · job queue with `SKIP LOCKED` (Solid Queue) · LRU cache (Solid Cache) · rate limiter (`rate_limit`) · RESP-like key-value server (Redis) · server-sent events (Turbo Streams) · Git object store · RAG from scratch · LLM agent loop.

**Flow:** predict how the real thing works → spec and milestones → TDD loop per milestone → break it on purpose → compare with the real implementation (with `read`) → explain it again and compare with your prediction.

| Command | What it does |
|---|---|
| `menu` | 3 builds matched to your current plans |
| `start <project>` | Full flow |
| `next` / `hint` / `check` | Milestone work |
| `break` | Provoke the classic failure |
| `compare` | Compare with the real implementation |
| `explain` | Feynman check |

### 5.7 `read`: code reading

**Start:** `/dojo:read read How does Solid Queue avoid two workers taking the same job?`

**Flow:** predict → map the repo (README, structure, entry points, **tests**) → trace one path, hop by hop, narrating while it asks What / How / Why / What-if questions → archaeology (`git blame`, the commit, the pull request) → experiment in a local clone → compare with your prediction and your code, and extract 1 or 2 idioms → explain the flow in your learning language.

| Command | What it does |
|---|---|
| `read <question or repo>` | Full flow |
| `suggest` | 3 reading targets matched to your plans |
| `trace <feature>` | Only the tracing step |
| `why <permalink>` | Archaeology on one line |
| `idioms` | Idioms of the language or framework found, to reuse in your code |
| `compare` | The read code vs your implementation |

### 5.8 `design`: design docs and system design

**Architecture simplicity ladder:** does it need to exist → monolith → jobs → caching → indexes and replicas → partitioning → separate service (last).

| Command | What it does |
|---|---|
| `doc <feature>` | Design doc you write, section by section: context, goals and non-goals, requirements **with numbers**, at least 2 options, design, failure modes, security, rollout, observability, decision |
| `adr <decision>` | Architecture decision record: context, decision, consequences |
| `practice <prompt>` | 45-minute system design mock with a rubric |
| `estimate` | Back-of-the-envelope drills |
| `review <doc link>` | A design-review panel on your doc |

### 5.9 `teach`: learn by teaching

**Start:** `/dojo:teach ideas`, then `/dojo:teach write <idea or format>`

**Formats:** TIL, blog post, README, LinkedIn post, talk, internal doc or runbook.

**Flow:** pick an idea from your logs → **you** write the one-sentence takeaway → outline shaped by questions → fast first draft → feedback passes (accuracy → structure → clarity → language → voice) as comments, never rewrites → confused-reader test → publish checklist → log it (and add it to the Story bank if it's strong).

| Command | What it does |
|---|---|
| `ideas` | 5 topics from your own logs |
| `write <idea or format>` | Full flow |
| `outline` / `review` / `english` / `reader` / `title` / `publish` | Single steps |
| `talk <topic>` | Talk outline, timing, rehearsal and Q&A |

### 5.10 `interview`: interviews and job search

**Honesty rule:** no invented experience, metrics or stories, ever.

**Feedback rubric after every answer:** content, seniority signals, communication and language, each scored 1 to 4 with one improvement. Then you **retry**.

| Command | What it does |
|---|---|
| `plan <role, market, date>` | Weekly prep plan, with verified research on the role or company |
| `stories` | Build the Story bank (8 to 10 STAR stories from your real work) |
| `behavioral` | One question at a time, rubric, retry |
| `technical <topic>` | Questions on what you've really studied, with senior follow-ups |
| `live-coding` | Pair-programming interview: think aloud, tests first, no solutions given |
| `system-design <prompt>` | 45-minute mock (deeper practice: `/dojo:design practice`) |
| `cv <job post>` | Critique of the CV **you** write (impact, metrics, keywords, regional norms) |
| `linkedin` | Same for your profile |
| `take-home <brief>` | Plan the approach without it writing anything |
| `negotiate` | Verified salary ranges, employment setups when the target market is in another country, and a role-play. Not legal or tax advice. |
| `mock` | Full interview loop and written debrief |
| `debrief <notes>` | After a real interview |
| `questions` | Your questions for the interviewer |

### 5.11 `roadmap`: career roadmaps

**Use it when:** you have a goal with a deadline (a role, a market, a date) and want one plan that covers research, gaps, projects, weeks and the job search, then keeps working as you go.

**Rules it never bends:** dated and labeled market data; every link opened or flagged; projects that start from real problems documented by target companies (inspired by, never a clone); measurable criteria and a failure drill for each project; dates computed by script; you build, it never writes your code, tests or posts; the published workspace is the source of truth.

**Stages (`new <goal>`):** 0 intake, 1 market research, 2 gaps and priorities, 3 real-problem projects, 4 calendar, 5 weekly pages with a Dojo session plan, 6 rules, job search and checklist, 7 publish, 8 verify. It stops for your yes after each stage. You can say "continue through all stages" and it will run 3 to 8 without stopping, still labeling anything unverified.

| Command | What it does |
|---|---|
| `new <goal>` | The full flow in stages: intake, market research, gaps and priorities, real-problem projects, calendar, weekly pages, rules and job search, publish, verify. Checkpoint after each stage |
| `research` / `projects` / `weeks` | Run only one stage |
| `publish` | Create or update the workspace (Notion by default, or a Doc) |
| `verify` | Checklist on an existing roadmap: dates, links, sources, criteria, session plans |
| `shift <new start date>` | Move every date, in the roadmap and in the published workspace |
| `extend <topic>` | Add a block (for example DevOps), showing the calendar cost first |
| `update` | Read the published workspace, report progress, propose one adjustment at a time |
| `planb` | Compress the roadmap for fewer hours per week |

**Step by step, with a short test plan:**

1. `/dojo:roadmap new data engineering`
2. Intake (one message): goal and deadline, starting point, hours per week and start date, where to publish. For a test, say so: "test only, 8 weeks, 2 projects, separate private draft". It restates your goal in 3 lines and waits for a yes.
3. Market research: a table of signals with source, date and what to conclude, plus a note on how to read the data. Conflicting data is shown side by side, and missing regional data is marked as missing with where to verify it.
4. Priorities: Tier 1 (without this, do not apply), Tier 2, Tier 3, and what goes down.
5. Projects: for each, the real problem with the numbers the source discloses (and what it does not), what you build, success criteria, failure drill, what you cannot reproduce, and which dojos help.
6. Calendar and Plan B, then weekly pages, then rules, job search and checklist.
7. Publish: a private draft by default (marked TEST for a test), a Weekly Plan database with one row per week, child pages for projects, rules, job search, checklist and sources, and a Start Here page.
8. Verify: it reports what it checked (dates, links, criteria, session plans, structure) and what it could not.
9. Then: `/dojo:hub profile`, `/dojo:belt intake`, register the roadmap in the Dojo index (the hub reads the index, not Notion), and `/dojo:hub today`.

**How it connects:** each weekly page lists real dojo commands (`/dojo:sensei`, `/dojo:design`, `/dojo:refresh`, `/dojo:teach`, `/dojo:interview` and so on). Milestone weeks add a `refresh` and a `teach` step. After a retro, `/dojo:roadmap update` reads your Notion statuses and proposes one change at a time.

---

## 6. Shared concepts for technical work

These work the same in `sensei`, project mentors (spin-offs) and `fundamentals`.

### Profile, per-project stack and Stack equivalents
- **Profile** (`/dojo:hub profile`): your languages, stack, goal, market and hours. Every skill reads it first.
- **Per-project stack:** a stack named in the request or in a plan, brief or project doc (its **Stack** line) wins over the profile for that work only, e.g. `/dojo:spark idea ... built in Go` or `/dojo:sensei plan Learn Python`.
- **New stacks:** taught as new (white belt unless verified), with your profile's stack as a bridge for comparisons and false friends.
- **Stack equivalents:** every skill carries a table for Rails, Django, Laravel, Node, Spring Boot, Go and .NET (test runner, eager loading, query counts, jobs, caching, realtime, debugger, standard library, source to read, deploy), so translations are consistent. For other stacks, it builds the same table from the official docs.
- **Skill map** (`/dojo:belt`): every skill reads your belts to skip what's solid and aim at gaps, and logs evidence of progress.

### Simplicity ladder (Ponytail / YAGNI)
1. Is it needed at all?
2. Does the language's standard library cover it?
3. Does a Rails or platform built-in cover it?
4. Does an already-installed dependency cover it?
5. Can it be solved in one clear line?
6. Minimum custom code that passes the test.

Expect: *"Which rung are you on, and why not the one above?"*

### Guided test design
It never writes your tests. It asks one question at a time: the behavior in one sentence → Given / When / Then → the smallest example → which kind of test → what failure you expect → what could go wrong → would it fail if the code were broken? Over time it asks less.

### Tiered hints
1. Conceptual → 2. Concrete → 3. Fragment with gaps → 4. Full solution (only if you tried and ask; then you explain it line by line).

### Refactors: when and why (`refactor`, `patterns`)
Refactors follow the TDD rhythm, in three moments:

| When | What happens | Why then |
|---|---|---|
| **Red and Green** | Silence about refactors. Only ⚠ one-line security alerts. | Getting to green is enough load at once; ideas mid-cycle split your attention. |
| **Refactor step of each cycle** (tests green) | *"What bothers you about this code now?"* You name the smell, then get at most 2 refactorings by name, each with its why (what it fixes, what it costs, when not to use it). You do them, tests green. | Feedback is most useful while the code is fresh, and spotting the smell yourself sticks far better than reading it. |
| **Session close** | Up to 3 structural refactors (duplication for the third time, an object doing too much, a pattern the pain now asks for) go to the **Refactor backlog** with their trigger. Not done now. | The rule of three needs several cycles to show; a long list at the end overwhelms. The top item can open the next session, and `exam` and `interview` draw from it. |

`refactor` runs the Refactor step at any time; `refactor backlog` shows and reprioritizes the list.

### Patterns and `yours`
- Patterns are suggested **by name** only when the code shows real pain, at the moments above, with their cost and when not to use them.
- `yours`: the mentor's approach in words plus 1 to 3 verified links to real code. No code is written for you.

### Trade-off sentence
> We chose **X** over **Y** because **Z**. We accept **cost W**. We'll revisit when **V**.

### Performance findings (`check`, `perf`)
1. What fails (file and line) → 2. Why at scale (numbers) → 3. How to prove it (`EXPLAIN ANALYZE`, `strict_loading`, `assert_queries_count`, `Benchmark`) → 4. How to optimize (options by name, simplest first, with trade-offs and verified links) → 5. How to confirm (same measurement, plus a regression test).

### Security findings (`check`, `security`, and while you code)
1. What fails (file and line) → 2. How it's exploited (a concrete attack and its impact) → 3. How to prove it (a failing test you design, e.g. signed in as another organization's user expecting a 404, or a scanner from your stack's doc) → 4. How to fix (options by name, framework built-ins first, with trade-offs and verified links to the stack's security guide or OWASP) → 5. How to confirm (the same test green, kept as a regression test).

- **Proactive:** while you code, a security smell is flagged at once in one line (⚠ Security: …), with the full finding at the end of the TDD cycle.
- **What it scans for:** authorization and data scoped by tenant (IDOR), mass assignment, SQL injection, XSS (including Turbo Streams and Stimulus), CSRF and sessions, authentication and rate limiting, secrets and PII in logs, open redirects and SSRF, unsigned webhooks, file uploads, AI risks (prompt injection, trusting LLM output, RAG retrieval across tenants), vulnerable dependencies and config.
- **Severity:** an exploitable finding is a blocker and is never logged as a deferred shortcut; defense-in-depth items can wait, with their trigger.
- **Attacker's mindset:** before fixing, it asks how you would abuse the code, and lets you find the attack first.
- **Project types decide what to check:** a project can be a web app, an API, a mobile app, use LLM features or AI agents, or several at once. Each type has a seed in [`security-rules/types/`](../security-rules/types/) with its risk categories, from the standard that fits: OWASP Top 10 (web), OWASP API Security Top 10, OWASP Mobile Top 10 and MASVS (mobile), OWASP Top 10 for LLM Applications, OWASP Top 10 for Agentic Applications. Types without a seed (a CLI tool, a library or gem, a desktop app, a data pipeline, IoT…) are built from the matching OWASP project or the platform's official guidance. It never assumes a project is a web app.
- **The stack decides how:** for each stack you use, `sensei` keeps a **Security rules: <stack>** doc in your Dojo index, created at the first security check on that stack and shared by every project on it: versions, the types it covers, one row per category (safe idiom, smell, how to prove it with a test, built-in fix, verified link), and the stack's scanners. Nothing project-specific and no personal notes go there.
- **The project ties them together:** its doc gets a **Security** section: types and stack docs (e.g. *web app + API + LLM features · Security rules: Rails*) and its own rules (e.g. *every query goes through the current organization*), updated when it adds a type (say, a mobile client).
- **Your findings, in their own doc:** each finding you prove with a test and fix gets an entry in your **Security findings log**, one doc for all your projects and stacks. You write it, in your own words, with questions from the mentor: date, project, stack, type, category, what failed and where, how it could be exploited, the test, the fix, and the **Rule I'll follow**. Kept apart from the stack doc because the stack doc is reference material that gets re-verified and shared, while the log is your own history. A rule that repeats is promoted to the stack doc's row (if it's about the stack) or the project's Security section (if it's about the project). Entries go to your review queue, and `/dojo:interview` can mine them for stories. `spinoff` checks both before writing a project mentor, and creates any missing stack doc.
- **Seeds:** when this repo has a stack seed in [`security-rules/stacks/`](../security-rules/stacks/) (today: [Rails](../security-rules/stacks/rails.md)), `sensei` copies it after opening its links again. Otherwise it builds the doc from the stack's official security docs and the OWASP Cheat Sheet Series, with every source opened first. A category of one of your types with no row yet gets one before anything is reported. Sources are re-checked when a standard or the stack's major version changes, or every 6 months. A project on several stacks (e.g. a Rails API and a React Native app) gets one doc per stack. See [`security-rules/README.md`](../security-rules/README.md).
- **Across the Dojo:** the other skills use the same docs.
  - `debug`: a bug whose root cause is a security flaw is a finding. The regression test is the exploit test, it checks the stack doc's row (or suggests `/dojo:sensei security` to add one), and you write the findings log entry, linked from the Bug journal.
  - `design`: the design doc's security section starts from the project's Security section and stack docs (working out the types if they're missing), lists the categories the feature touches with the test that proves each, checks the findings log for rules that apply, and adds new project rules to the Security section.
  - hub: the Dojo index lists every Security rules doc and the findings log, `status` flags a stack doc not re-checked in 6 months, and the retro asks you for one **Rule I'll follow** from memory.
  - `belt`: each proven, fixed and written-up finding is evidence for the security subskill it touches, and a category that keeps failing is flagged as a gap.
  - `refresh`: a security refresh builds its map from the project's types and stack doc and uses your findings as recall items; `due` includes the rules from the log.
- **Only for software:** the check runs only when the work produces or reviews software. Learning French, marketing or trading gets no security check, Security section or security docs. If such a plan's deliverable includes an app, the check covers that app.

---

## 7. Use cases, step by step

### UC1. First day with the Dojo
```
/dojo:hub
```
**Expect:** it creates the Dojo index and asks for your big goals, then registers any existing plans and recommends your first step with the exact command.

### UC2. Not sure what to do with 30 minutes
```
/dojo:hub today
```
**Expect:** one recommendation plus one alternative, each with its command and a one-line reason. It won't start the session itself.

### UC3. From idea to building it
```
/dojo:spark idea An app that helps small restaurants predict ingredient orders
```
**Expect:** questions, 6 to 8 angles, a scoring table, verified competitors, an interview script and kill criteria. It will push back if the idea is weak.

After the interviews:
```
/dojo:spark update 5 of 8 owners order daily by WhatsApp and waste 10% of produce
/dojo:sensei plan RestockAI, using the brief at <link>
/dojo:sensei spinoff RestockAI
/dojo-restockai next
```
**Expect:** a skill-gap pretest, a walking skeleton deployed in milestone 1, and a review card for the new `dojo-restockai` skill.

### UC4. Learning one concept (Facade)
```
/dojo:sensei learn Facade pattern, applied to Deskly
```
**Expect:** a question before any explanation, the contrast with Adapter and a service object, verified links, a small TDD exercise wrapping Deskly's LLM call, and the concept coming back in your review queue in 1, 3 and 7 days.

### UC5. Learning a whole domain
```
/dojo:sensei plan logistics fundamentals for a software engineer
```
**Expect:** a pretest, a map of the core 20% (OTIF, lead time, inventory turnover...), a glossary in your learning language, two project options, and a plan doc.

### UC6. A regular project session (example: Deskly)
```
/dojo-deskly next
```
**Expect:** tests run first, a small slice, a test list built together, guided test questions, the ladder question before code, a senior review, up to 3 language corrections, doc ticks and a decisions log entry.

### UC7. A bug you can't crack
```
/dojo:debug bug Tickets get assigned to two agents when they click at the same time
```
**Expect:** it asks for the exact behavior and logs, makes you reproduce it as a failing test with threads, asks for hypotheses with predictions, suggests experiments by name (a row lock, `EXPLAIN`, logs), and never tells you the fix. At the end you explain it like in a standup, and it goes into the Bug journal.

### UC8. Understanding what's under Solid Queue
```
/dojo:fundamentals start job queue on Postgres
```
**Expect:** you first predict how it works. You get the relevant Postgres docs section (verified) and 5 milestones. You build it with TDD, provoke two workers claiming the same job, fix it with `SKIP LOCKED`, then compare it with the real implementation:
```
/dojo:read read How does Solid Queue claim jobs?
```

### UC9. Before a big feature (example: RAG in Deskly)
```
/dojo:design doc Hybrid search knowledge base for Deskly
```
**Expect:** section-by-section questions, numbers required ("How many articles per org? What latency?"), at least 2 options (Postgres full-text + pgvector vs an external search service), failure modes, and a trade-off sentence. Then `/dojo-deskly next` to implement it.

### UC10. System design practice
```
/dojo:design practice Design a helpdesk with AI-suggested replies for 10,000 companies
```
**Expect:** a 45-minute mock with realistic interviewer answers, checked math, 1 or 2 deep dives, and a scored rubric including your language.

### UC11. Writing about what you learned
```
/dojo:teach ideas
/dojo:teach write Blog post: building a job queue on Postgres from scratch
```
**Expect:** you write the takeaway, outline and draft; it comments in passes (accuracy, structure, clarity, language, voice), plays a confused reader, and gives you a publish checklist. It never rewrites paragraphs.

### UC12. Preparing for interviews
```
/dojo:interview plan Senior Rails engineer, remote for a US or EU company, March 2027
/dojo:interview stories
/dojo:interview behavioral
```
**Expect:** a weekly prep plan, 8 to 10 STAR stories mined from your real decisions and bug journals, one question at a time, a 4-axis rubric and a retry on every weak answer.

### UC13. CV for a specific job post
```
/dojo:interview cv <job post link>
```
**Expect:** a critique of the CV **you** wrote: impact-first bullets, real metrics, missing keywords, regional format norms. At most one example rewrite of a single bullet, if you ask.

### UC14. Negotiating an offer
```
/dojo:interview negotiate
```
**Expect:** verified salary ranges with dates, the trade-offs of direct employment, an employer of record or contracting from your country, a role-play with a recruiter, and a one-time note that it's not legal or tax advice.

### UC15. Weekly retro
```
/dojo:hub retro
```
**Expect:** the week's evidence, 3 questions, 5 interleaved review questions from different plans, your language trend, keep/change/stop, the top 3 for next week with commands, and suggestions for `teach` or `interview`.

### UC16. Back after two weeks off
```
/dojo:hub catchup
```
**Expect:** a short status, the 5 most important review items, and one small restart task per plan.

### UC17. Do I still remember SQL?
```
/dojo:refresh refresh SQL
```
**Expect:** a map (joins, aggregation, CTEs, window functions, indexes and EXPLAIN, transactions and isolation), then one question or small query at a time with your confidence. You get a retention map such as "joins solid, window functions shaky, **isolation levels: sure and wrong**". Then a refresh of only those weak points, and re-tests scheduled in 1, 3 and 7 days. Next time:
```
/dojo:refresh again SQL
```

### UC18. Before a technical interview
```
/dojo:refresh quick Rails testing
```
**Expect:** 5 items in about 10 minutes and a retention map. It offers the full refresh if anything is weak. `/dojo:interview plan` schedules these refreshes for you, before the technical mocks.

### UC19. Mapping what you know
```
/dojo:belt intake
```
**Expect:** an interview about your target role, experience and the strengths and weaknesses you believe you have; a proposed area map you can adjust; a quick self-rating table; then one question or small exercise at a time, aimed at your strongest claims and your named weaknesses. You get a calibration ("you rated testing brown; verified: green; you underrated databases"), target belts for your role, your top 3 gaps with exact commands, and a saved **Baseline**.

### UC20. Seeing your progress after three months
```
/dojo:belt grading
/dojo:belt compare
```
**Expect:** a short exam on the areas that changed, a new snapshot, and a table of baseline → now → target per area with a chart, the evidence behind each change, how your self-ratings got closer to reality, and 2 or 3 lines to reuse in interviews.

### UC21. Where do my ideas and plans stand?
```
/dojo:spark ideas
/dojo:sensei list
```
**Expect:** your ideas by stage, and your learning requests by stage with progress, stalled ones first, each with the exact command to resume. Stages change on their own: a plan from a brief marks the idea **Planned**, a spin-off marks it **Building**, a kill criterion marks it **Killed**.

### UC22. Picking up where you left off
```
/dojo:sensei list
```
```
> Your learning requests
>
> | # | Request | Type | Stage | Progress | Last session | Next step |
> |---|---|---|---|---|---|---|
> | 1 | Learn Go for backend services | plan | 🐢 Stalled | 4/12 | 16 days ago | Week 3: goroutines and channels |
> | 2 | Postgres row locking | learn | ▶ Active | 5/8 | 2 days ago | Break it on purpose: two workers |
> | 3 | Logistics fundamentals | plan | ⏸ Paused | 2/10 | Oct 30 | Revisit Dec 15 |
> | 4 | Facade pattern | learn | ✅ Done | 8/8 | Nov 20 | Re-test due Dec 4 |
>
> "Learn Go" has been stalled for 16 days. Resume, pause or drop it?
```
Reply with just the number of the one you want to continue:
```
1
```
```
> Resuming "Learn Go for backend services" (back to ▶ Active).
> Where you stopped: week 3, after the worker pool exercise.
> Next: goroutines and channels.
> Warm-up, no notes: what does `go func()` return, and how would you wait for 10 goroutines to finish?
```
**Expect:** a short recap, 2 or 3 warm-up questions on what came before, then the normal session (concept, practice, project, review, close), and the row updated at the end.

Other ways to get there:
- `/dojo:sensei session 2` or `/dojo:sensei session Postgres row locking`: go straight to that request.
- `/dojo:sensei session`: continues the only active request, or shows the list and asks.
- `/dojo:sensei learn Postgres row locking`: if that `learn` is already open, it resumes from its next step instead of starting over.
- `pause 3` or `drop 3` right after `list`: change a stage without opening a session.
- `/dojo:hub`: if you don't know which one to pick, the hub recommends one based on your time, deadlines and gaps.

### UC23. Security for a new stack and project type
```
/dojo:sensei plan Learn Kotlin by building an Android client for Deskly
/dojo:sensei security
```
**Expect:** it works out the project's types first: here a **mobile app** talking to an existing **API**, so the categories come from [`types/mobile-app.md`](../security-rules/types/mobile-app.md) (OWASP Mobile Top 10 and MASVS: secrets in the app, secure storage, cleartext traffic, deep links, authorization decided on the server) and [`types/api.md`](../security-rules/types/api.md). It writes *mobile app + API · Security rules: Kotlin/Android, Security rules: Rails* in the plan's Security section. There's no Kotlin seed yet, so it builds **Security rules: Kotlin/Android** from the official Android security docs and OWASP, with every link opened: one row per mobile category (e.g. insecure data storage → the token lives in the Android Keystore-backed storage, proved by a test that it isn't in plain preferences), and the scanners available. Your existing **Security rules: Rails** doc covers the API side. It asks which rows you want to understand first and adds them to your review queue. After each real finding you fix, you write its entry in your **Security findings log** (created at your first finding), ending with the **Rule I'll follow**.

### UC24. Refactors without breaking your flow
```
/dojo-deskly next
```
**Expect:** while you write the test and make it pass, no refactor talk. At each Refactor step: *"What bothers you about this code now?"*, then at most two refactorings by name with their why, done by you with the tests green. At the close, up to 3 structural refactors go to `docs/refactor-backlog.md` with the trigger that makes each worth doing; the top one may open the next session. Run `refactor` any time to do the Refactor step on demand, or `refactor backlog` to review the list.

---

## 8. What to expect (and what not to)

### It will
- **Speak your learning language** all the time (English by default), with up to 3 corrections at the end of each session.
- **Ask before explaining.** You'll try first, and failing first is part of the method.
- **Ask one question at a time** when guiding tests, debugging, designs and interviews.
- **Verify every link**, so resources can take a little longer.
- **Push back** on over-engineering, weak trade-offs, skipped tests, vague requirements and weak ideas.
- **Tick progress only when it's real:** applied, tested and explained by you.
- **Hand off** to the right dojo with the exact command.

### It won't
- **Write your code, tests, designs, CV, stories or posts.** At most a full solution after you've tried and explicitly asked, which you then explain back.
- **Approve work with red tests.**
- **Give long resource lists** (1 to 3, with the exact section).
- **Invent** experience, metrics, competitors or facts.
- **Give financial, medical, legal or tax advice.**
- **Flatter you.** Progress gets one line of celebration, and weak work gets honest reasons.

### Signs it's working
- Review questions get easier week by week.
- You need fewer hints and fewer guided test questions.
- You explain the day's concept in your learning language without notes.
- Your decisions log, Bug journal, Security findings log and Story bank keep growing, and you can defend each entry.
- You start predicting how frameworks work before reading their code, and getting it right.

### When something feels off
- **Too easy or too slow:** "This is too easy, skip the basics."
- **Too hard:** "I'm lost." It drops a level and changes the angle.
- **No time:** `review` or `/dojo:hub today` instead of skipping days.
- **Overloaded:** `/dojo:hub status`, then pause one plan.

---

## 9. Routines: a week and a month

### A typical week

| Day | Activity | Time |
|---|---|---|
| Mon | `/dojo:hub today` → project session (`/dojo-<project> next`, or `/dojo:sensei list` and pick one by number) | 90 min |
| Tue | `/dojo:sensei review`, `/dojo:refresh due` or `/dojo:fundamentals next` | 15 to 60 min |
| Wed | Project session | 90 min |
| Thu | `/dojo:read` or `/dojo:sensei learn` on something that came up | 45 min |
| Fri | Project session | 90 min |
| Sat | `/dojo:teach` (a TIL) or `/dojo:interview behavioral` | 30 to 45 min |
| Sun | `/dojo:hub retro` | 20 to 30 min |

Bugs and design work happen when needed: `/dojo:debug` as soon as you're stuck for about 15 minutes, `/dojo:design doc` before any big feature. New idea mid-week? `/dojo:spark park <idea>` saves it in one line without derailing you.

### A typical month

| Week | Focus |
|---|---|
| 1 | Project milestone + one `fundamentals` build linked to it |
| 2 | Project milestone + `read` on the real implementation |
| 3 | Project milestone + `/dojo:design doc` for the next big feature |
| 4 | Finish the milestone + `teach` post + `/dojo:interview mock` with the month's material + `/dojo:belt update` and `compare` + a look at `/dojo:spark ideas` (promote, pause or kill parked ideas) |

---

## 10. FAQ

**Do I need to use all the skills?**
No. The core is `hub`, `belt`, `sensei`, `refresh` and your project mentor. Use the others when the work calls for them; the mentors will suggest them.

**Can I start a new chat every session?**
Yes. Everything important lives in docs (the Dojo index, plans, logs), and every skill reads them first.

**What happens to my docs if I reinstall or update the skills?**
Nothing is lost: your docs stay where they are, and the skills read them again next session.

**How do I see what I've asked for and where it stands?**
`/dojo:sensei list` for learning requests and projects, `/dojo:spark ideas` for ideas, or `/dojo:hub status` for everything at once. Stalled items are flagged, and the weekly retro asks you to resume, pause or drop them.

**How do I continue a session from another day?**
Open any new chat and run `/dojo:sensei list`, then reply with the row number. Or go straight there with `/dojo:sensei session <topic or #>`. It opens with a short recap and warm-up questions (see UC22).

**Can I use a different stack for one project?**
Yes. Name it in the request ("build this in Go") or in the plan or brief. That project uses it; your profile stays the default for everything else. A stack you don't know yet is taught as new, bridged from what you already know.

**Why doesn't it suggest refactors while I'm coding?**
It waits for green. While you write the test and make it pass, it stays quiet (except for one-line security alerts), so you can focus. Small refactors come at each Refactor step, with their why, and bigger ones go to the Refactor backlog at the close (see section 6). Run `refactor` if you want that step now.

**Does the security check work for my stack, or for a mobile app?**
Yes. The skills carry no checklist of their own. What to check comes from the project's **types** (web app, API, mobile app, LLM features, AI agents, or others built from the matching OWASP project), and how to check it comes from a **Security rules: <stack>** doc per stack, seeded from [`security-rules/stacks/`](../security-rules/stacks/) (today: Rails) or built from the official security docs. See [`security-rules/README.md`](../security-rules/README.md). Contributions of type and stack seeds are welcome.

**Where do I write what I learned from a security problem?**
In your **Security findings log**, one doc for all your projects, created at your first proven finding. You write each entry yourself: what failed, how it could be exploited, the test that proved it, the fix, and the **Rule I'll follow**. The stack's Security rules doc only holds the stack's rules, and project-specific rules go in that project's Security section.

**If I learn French (or another non-technical topic), will it bring up security?**
No. The security check runs only when the work produces or reviews software, so a language, marketing or trading plan gets no security check, Security section or security docs. If the plan's deliverable includes software (say, a flashcards app to practice French), the check covers that app.

**How do I create a new project mentor?**
`/dojo:sensei plan ...` (or plan from a brief), then `/dojo:sensei spinoff <project>`. You'll get a `dojo-<project>` skill to review and save.

**Why won't it just give me the answer?**
Because the goal is that **you** can do it, in an interview and on the job. Use `hint` to go one level at a time; the full solution is available after you've tried.

**Which model should I use?**
The skills aren't tied to a model. As a practical default, a balanced mid-tier model (for example Sonnet) covers `hub`, `sensei`, `refresh`, `read`, `debug` and `teach`. Use the strongest model you have (for example Opus) for `design`, `interview` mocks and reviews of milestone repos or security findings, where judgment matters most. A small, fast model (for example Haiku) is fine for short `refresh quick` checks, but not for debugging or design. These are suggestions from use, not benchmarks. If the model hands you the solution before you tried, or recommends links it never opened, switch to a stronger one.

**Can I change a skill?**
Yes. Ask Claude to update it, and you'll get a review card to save the change.
