# The Dojo

**Skills for learning and building by doing, with a guide at your side instead of someone who does it for you.**

AI can write the code for you. That's exactly why fundamentals matter more than ever. The Dojo is a set of skills for Claude where **you** write the code, the tests, the designs and the posts, and Claude acts like a sensei: it asks, hints, reviews, and points you to verified sources. It never hands you the answer before you've tried.

It works for technical topics (software, system design, DevOps, AI engineering) and non-technical ones (languages, marketing, trading, a new business domain like logistics or healthcare).

**Website:** [haessr.github.io/dojo-skills](https://haessr.github.io/dojo-skills/)

**Contents:** [Skills](#the-skills) · [Install](#install) · [Quick start](#quick-start) · [How a project flows](#how-a-project-flows) · [Commands](#commands) · [Examples](#examples) · [What to expect](#what-to-expect) · [A typical week](#a-typical-week) · [Defaults and the profile](#defaults-and-the-profile) · [Full guide](docs/GUIDE.md)

---

## The skills

| Skill (`/dojo:<name>`) | What it does |
|---|---|
| `hub` | **Hub.** Sets your profile, shows status across all your plans, recommends what to do today, routes you to the right dojo, runs your weekly retro. |
| `belt` | **Skill map with belts.** An intake exam of your domains and technologies, self-assessment checked against evidence, gaps versus your target role, evidence-based promotions, and baseline vs now. |
| `spark` | **Idea → MVP brief.** Brainstorms angles, checks competitors, designs cheap validation tests, cuts scope to one core loop. |
| `sensei` | **Mentor for any topic.** Focused deep dives, multi-week plans with a deliverable project, plans from an MVP brief, and dedicated project mentors (spin-offs). |
| `refresh` | **Do I still remember it?** Diagnoses what's solid, shaky or forgotten, refreshes only the weak points, schedules re-tests. |
| `debug` | **Debugging coach.** Scientific method: read the error, reproduce, hypothesize, experiment, root cause, fix with a test. You find the bug. |
| `fundamentals` | **Build your own X.** HTTP server, job queue, ORM, cache, RAG, agent loop, with the standard library, then compared with the real thing. |
| `read` | **Code reading.** Predict, map, trace one path through a real codebase, and answer why-questions. |
| `design` | **Design docs, ADRs and system design practice.** Requirements with numbers, options, failure modes, trade-offs. |
| `teach` | **Learn by teaching.** You write the post, README or talk; it outlines with questions, plays a confused reader and coaches your writing. |
| `interview` | **Interview coach.** Story bank from your real work, behavioral, technical, live-coding and system design mocks, CV review, negotiation practice. |
| `roadmap` | **Career roadmap builder.** A dated, market-researched plan with real-problem projects, one page per week with a Dojo session plan, published in Notion or Docs and kept alive with `shift`, `extend` and `update`. |

Plus an example of a project mentor in [`examples/dojo-deskly`](examples/dojo-deskly/SKILL.md): what `/dojo:sensei spinoff` generates for a long project.

### Shared rules

- **You do the work.** Code, tests, designs, stories and posts are yours.
- **Evidence first.** A test, a question or a criterion before the work; you try before you're taught.
- **Tiered hints.** Concept → concrete → fragment with gaps → full solution only after you've tried and asked.
- **Verified links only.** Every resource is opened before it's recommended.
- **Docs are memory.** Plans, briefs and logs live in docs, indexed in a **Dojo index** with each item's stage and progress, so every session can start in a new chat and you can always see what's moving.
- **Your profile and Skill map adapt everything.** Learning language, stack, career goal, market, and what you already know.

---

## Install

### Claude Code

Every skill runs as **`/dojo:<name>`**: `/dojo:hub`, `/dojo:sensei`, `/dojo:debug`... Install it one of these two ways (not both, or every skill shows up twice):

**Option A: from the marketplace.** Updates come through `/plugin`.

```bash
claude plugin marketplace add haessr/dojo-skills
claude plugin install dojo@dojo-skills
```

**Option B: from a clone, no marketplace.** Handy if you want to edit the skills or follow `main`.

```bash
git clone https://github.com/haessr/dojo-skills.git
cd dojo-skills
./scripts/install-claude-code.sh
```

The script links the plugin into `~/.claude/skills/dojo`, where Claude Code loads it as a skills-directory plugin, so `git pull` updates it. Options: `--copy` (copy instead of link), `--project` (install into `./.claude/skills/dojo` of the current repo, to share with a team), `--force` (replace an existing install), `--uninstall`. Start a new Claude Code session afterwards.

To try it once without installing: `claude --plugin-dir ./plugins/dojo`.

### claude.ai (web, desktop and mobile apps)

claude.ai has no plugin namespaces, so the skills are packaged as **`/dojo-<name>`**: `/dojo-hub`, `/dojo-sensei`, `/dojo-debug`...

1. Download the zips from the [latest release](../../releases), or build them yourself:
   ```bash
   ./scripts/build-zips.sh   # writes dist/dojo-hub.zip, dist/dojo-sensei.zip...
   ```
2. In Claude, go to **Customize > Skills**, upload each zip, and make sure the skill is enabled. Skills require code execution to be turned on in your settings.
3. Upload at least `dojo-hub` and `dojo-sensei`; add the others as you need them.

This README writes commands the Claude Code way (`/dojo:sensei`); on claude.ai, use a dash instead (`/dojo-sensei`).

---

## Quick start

1. **Set your profile:**
   ```
   /dojo:hub profile
   ```
   Your native language, the language you want to learn and work in, your stack, career goal, target market and weekly hours. Every dojo reads it.
2. **Map what you know (45 to 60 minutes, once):**
   ```
   /dojo:belt intake
   ```
   Belts per area, verified with questions and small exercises, and your gaps versus your target role. Every dojo uses it to personalize, and `/dojo:belt compare` shows your progress from this baseline.
3. **Ask what to do today:**
   ```
   /dojo:hub
   ```
4. **Start learning something:**
   ```
   /dojo:sensei learn Facade pattern
   /dojo:sensei plan logistics fundamentals for a software engineer
   ```
5. **Or start from an idea** (or just save it for later with `park`):
   ```
   /dojo:spark idea A tool that helps small restaurants predict ingredient orders
   /dojo:spark park A CLI that explains slow SQL queries
   ```
6. **Next time, pick up where you left off:**
   ```
   /dojo:sensei list
   ```
   Reply with a row number to continue it.

Every command is listed in [Commands](#commands), with sample sessions in [Examples](#examples). The full guide, with the shared concepts and 22 use cases, is in **[docs/GUIDE.md](docs/GUIDE.md)**.

---

## How a project flows

```
  first time:  /dojo:hub profile ─► /dojo:belt intake (Baseline)
  every day:   /dojo:hub ─ today · status · retro

  idea ─► /dojo:spark ─► MVP brief ─► /dojo:sensei plan ─► /dojo:sensei spinoff ─► /dojo-<project> next
  (💡 Parked → 🔍 Framing → 🧪 Validating → 📄 Brief ready → 📋 Planned → 🔨 Building → 🚀 Shipped)

  side dojos:  design · debug · fundamentals · read · sensei learn · refresh
  tell it:     /dojo:teach ─► /dojo:interview
  progress:    /dojo:sensei list · /dojo:spark ideas · /dojo:belt compare
  security:    each project's types (web, API, mobile, LLM, agents…) × a Security rules: <stack> doc per stack
```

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

Ideas and learning requests move through **stages** kept in the Dojo index, and they update on their own as you go, so you can always see what you asked for and what happened to it.

---

## Commands

Every command below runs as `/dojo:<skill> <command>` in Claude Code (on claude.ai: `/dojo-<skill> <command>`). Running a skill with no command starts its default flow.

### `hub`: start here every day

| Command | What it does | Time |
|---|---|---|
| `profile` | Create or edit your profile: languages, language coaching, stack, experience, goal, market, hours, time zone. `profile edit <field>` changes one field | 2 min |
| `today` (default) | Asks your time and energy, then recommends **one** thing plus one alternative, with the exact command | 2 min |
| `status` | Three tables: your ideas pipeline, your learning and projects (stage, progress, last session, next step), and other docs; stalled items flagged | 2 min |
| `retro` | Weekly retro: evidence, 3 questions, interleaved review across plans, language check, seniority signals (incl. a Rule I'll follow from the Security findings log), a stalled check (resume, pause or drop), keep/change/stop, top 3 for next week. Monthly: Skill map comparison | 20 to 30 min |
| `route <need>` | Which dojo and command fit a need described in plain words | 1 min |
| `index` | Show and fix the Dojo index | 5 min |
| `catchup` | After a break: short status, 5 key review items, one small restart task per plan | 10 min |
| `schedule` | Create a weekly scheduled task for your retro, if you agree | 2 min |

### `belt`: your skill map

| Belt | You can show that you... |
|---|---|
| ⚪ White | have never used it |
| 🟡 Yellow | followed a tutorial with it |
| 🟢 Green | built something real with help |
| 🔵 Blue | build with it on your own, test it, fix common problems |
| 🟤 Brown | handle edge cases and production issues, and explain the trade-offs |
| ⚫ Black | design with it at scale, review others and teach it |

| Command | What it does |
|---|---|
| `intake` | The entry exam: interview, area map, self-assessment, adaptive verification, calibration, target belts, Skill map and **Baseline** |
| `map` | Current belts vs targets, rusty flags, changes since the last snapshot |
| `update` | Promotions from the Evidence log (and proven findings in the Security findings log), one belt at a time, each confirmed with a short check |
| `evidence <text>` | Log evidence by hand |
| `grading` | Belt exam every 2 to 3 months, with a new snapshot |
| `compare` | Baseline (or any two snapshots) vs now: table, chart, narrative, lines to reuse in interviews |
| `gaps` | Gaps vs your target role, ranked, each with the next command |
| `area <name>` | Deep assessment of one area |
| `targets` | Show or change your target role and belts |

Self-ratings stay **[claimed]** until verified. **Rusty** marks a verified skill that failed two refresh re-tests in a row.

### `spark`: idea to MVP brief

| Command | What it does |
|---|---|
| `idea <text>` (default) | Full flow: capture → frame the problem → diverge (6 to 8 angles) → converge (scoring table) → reality check → validation plan → scope → metrics → technical shape → brief and handoff |
| `diverge` | More angles for the current problem |
| `challenge` | Devil's advocate: why it would fail, who already does it |
| `compete` | Verified competitor and demand research |
| `validate` | Riskiest assumptions, cheapest tests, interview script, kill criteria |
| `scope` | Core loop, story map, MoSCoW, time check |
| `brief` | Write or update the brief doc |
| `handoff` | The handoff block and the exact `sensei` command |
| `update <findings>` | After interviews or tests: go, sharpen or pivot |
| `ideas` | Your idea pipeline: each idea's stage (💡 Parked, 🔍 Framing, 🧪 Validating, 📄 Brief ready, 📋 Planned, 🔨 Building, 🚀 Shipped, ⏸ Paused, ❌ Killed, ↪ Pivoted), since when, next step and links |
| `park <idea>` | Save an idea in one line, without running the flow |

### `sensei`: mentor for any topic

| Command | What it does |
|---|---|
| `learn <concept>` | Focused deep dive in 1 to 3 sessions, with a micro-deliverable |
| `plan <topic>` | Multi-week plan: diagnosis, pretest, topic map, verified resources, deliverable project, plan doc |
| `plan <MVP>, using the brief at <link>` | Build-and-learn plan from a `spark` brief: technical breakdown, skill-gap map, walking skeleton first |
| `session [topic or #]` / `next` | The next session of a request: review → prior attempt → concept → practice → project → review → close. Right after `list`, reply with just a number to continue that row |
| `spinoff <project>` | Turn a long plan into a dedicated `dojo-<project>` mentor skill |
| `review` | Today's spaced review only |
| `exam` | 5 to 10 mixed questions on everything ticked |
| `hint` | The next hint level |
| `check` | Senior review of your current work |
| `resources <concept>` | 1 to 3 verified resources, with the exact section |
| `status` / `adjust` | Progress on one plan, or rework it if your time, goal or pace changed |
| `list` | Everything you've asked for (plans, `learn`, plans from a brief) with its stage (🆕 Requested, ▶ Active, 🐢 Stalled, ⏸ Paused, ✅ Done, 🔀 Spun off, 🗑 Dropped), progress and the command to resume it |
| `interview` | Quick mock on what you've learned |
| `tests` | Guided test design, one question at a time |
| `simplify` | Run the simplicity ladder on your code or idea |
| `patterns` | Patterns or refactorings by name when the code shows real pain, never the code |
| `yours` | How the mentor would have done it, in words plus verified links to real code |
| `perf` | Performance check: what fails, why at scale, how to prove it, how to optimize, how to confirm |
| `refactor` | The Refactor step now: you name the smell first, then up to 2 refactorings by name with their why. `refactor backlog` shows and reprioritizes the structural ones saved for later |
| `security` | Security check: what fails, how it's exploited, how to prove it with a failing test, how to fix, how to confirm. It also flags security smells in one line while you code, and an exploitable finding blocks the review. What it checks depends on the project's **types** (web app, API, mobile app, LLM features, AI agents…), and how, on your **Security rules: <stack>** doc (see below) |
| `tradeoffs` | Justify your decisions, with stress questions |

### Project mentors: `/dojo-<project>`

Created with `/dojo:sensei spinoff <project>` as a separate skill (see [`examples/dojo-deskly`](examples/dojo-deskly/SKILL.md)). It knows the project's milestones, acceptance criteria, resources and rules by heart. For technical projects, `spinoff` first makes sure the plan has a **Security** section and that a **Security rules: <stack>** doc exists for each stack (creating any that's missing), and the mentor keeps them current when the project adds a stack or a type.

| Command | What it does |
|---|---|
| `next` | The next session of the project |
| `status` | Progress by milestone (or month) and lane, and what's next |
| `check` | Senior review of your `git diff` |
| `hint` / `tests` | Next hint level, or guided test design |
| `exam` / `interview` | Questions on what's done, or a quick senior mock on the project |
| `incident` | Break-and-diagnose exercise on what's built |
| `resources <topic>` | Best resources, with the exact chapter |
| `simplify` / `patterns` / `yours` / `refactor` / `perf` / `security` / `tradeoffs` | The same senior criteria as `sensei`, including refactor timing and one-line security alerts while you code |

| Command | What it shows about the project |
|---|---|
| `/dojo-<project> status` | The detail: progress by milestone (or month) and lane, ticked items, what's next |
| `/dojo:sensei list` | The project as one row among your plans and `learn` requests, with its stage and progress |
| `/dojo:hub status` | The same row, in the "Learning and projects" table, next to your ideas and other docs |

A project mentor has no `list` of its own because it mentors a single project: `status` is its progress view, and `sensei list` and `hub status` are the views across everything.

### `refresh`: do I still remember it?

| Command | What it does |
|---|---|
| `refresh <topic>` (default) | Map, diagnose, retention map (solid / shaky / forgotten), refresh only the weak points, schedule re-tests |
| `quick <topic>` | 10-minute check: 5 items and the retention map |
| `again <topic>` | Re-test only what's due, with new questions |
| `drill <subtopic>` | Refresh one weak area directly |
| `due` | Everything due across plans and the Security findings log's rules, interleaved |
| `map <topic>` / `history` | Only the topic map, or past retention maps |

### `debug`: debugging coach

| Command | What it does |
|---|---|
| `bug <description>` (default) | Read the error → reproduce as a failing test → hypotheses with predictions → one-variable experiments → root cause → fix with TDD → prevent → Bug journal |
| `trace` | Read a backtrace or log line by line |
| `hypotheses` | Only the hypotheses step |
| `duck` | Rubber duck: short questions only |
| `bisect` | Guided `git bisect` |
| `postmortem` | A blameless postmortem you write |
| `journal` | Patterns in your bugs, and what to study next |

### `fundamentals`: build your own X

| Command | What it does |
|---|---|
| `menu` | 3 builds matched to your plans (HTTP server, job queue, mini ORM, cache, rate limiter, RAG, agent loop...) |
| `start <project>` | Predict → spec and milestones → TDD per milestone → break it → compare with the real implementation |
| `next` / `hint` / `check` | Milestone work |
| `break` | Provoke the classic failure |
| `compare` | Compare with the real implementation |
| `explain` | Feynman check |

### `read`: code reading

| Command | What it does |
|---|---|
| `read <question or repo>` (default) | Predict → map the repo → trace one path with What / How / Why / What-if questions → git archaeology → experiment → extract idioms |
| `suggest` | 3 reading targets matched to your plans |
| `trace <feature>` | Only the tracing step |
| `why <permalink>` | Archaeology on one line |
| `idioms` | Idioms found, to reuse in your code |
| `compare` | The code you read vs your implementation |

### `design`: design docs and system design

| Command | What it does |
|---|---|
| `doc <feature>` | A design doc you write section by section: requirements with numbers, at least 2 options, failure modes, rollout, decision |
| `adr <decision>` | Architecture decision record |
| `practice <prompt>` | 45-minute system design mock with a rubric |
| `estimate` | Back-of-the-envelope drills |
| `review <doc link>` | A design-review panel on your doc |

### `teach`: learn by teaching

| Command | What it does |
|---|---|
| `ideas` | 5 topics from your own logs |
| `write <idea or format>` (default) | Takeaway → outline by questions → your draft → feedback passes (accuracy, structure, clarity, language, voice) → confused-reader test → publish checklist |
| `outline` / `review` / `english` / `reader` / `title` / `publish` | Single steps |
| `talk <topic>` | Talk outline, timing, rehearsal and Q&A |

### `interview`: interviews and job search

| Command | What it does |
|---|---|
| `plan <role, market, date>` | Weekly prep plan, with verified research on the role |
| `stories` | Your story bank: 8 to 10 STAR stories from real work |
| `behavioral` | One question at a time, 4-axis rubric, retry |
| `technical <topic>` | Questions on what you've really studied, with senior follow-ups |
| `live-coding` | Pair-programming interview: think aloud, tests first, no solutions given |
| `system-design <prompt>` | 45-minute mock |
| `cv <job post>` / `linkedin` | Critique of what **you** wrote |
| `take-home <brief>` | Plan the approach without anything written for you |
| `negotiate` | Verified salary ranges and a role-play. Not legal or tax advice |
| `mock` / `debrief <notes>` / `questions` | Full loop, after a real interview, your questions for them |

### `roadmap`: career roadmaps

You draft nothing of the learning: the roadmap says what **you** build each week, and the other dojos coach it. Every market claim is dated and labeled third-party, and every link is opened before it is used.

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

---

## Examples

### First day: a Ruby backend developer
```
/dojo:hub profile
I'm a Ruby developer focused on backend.
- Native language: Spanish. I want to learn and work in English, with language coaching.
- Stack: Ruby on Rails 8, PostgreSQL, Hotwire. Built-ins over gems.
- Experience: 3 years, mid-level. Goal: senior backend role at a remote company by Q3 2027.
- Market: US/EU remote companies. 8 hours per week, America/Lima.
```
**Expect:** your profile back in a table to confirm, saved in the Dojo index. Then:
```
/dojo:belt intake
```
**Expect:** an interview, a proposed area map for a senior backend role, a quick self-rating table, then one question or small exercise at a time. You get a calibration ("you rated testing brown; verified: green"), your top 3 gaps with exact commands, and a saved **Baseline**.

### An ordinary day
```
/dojo:hub
> How much time do you have today, and how's your energy?
45 minutes, medium
> Best use: /dojo:sensei learn Postgres row locking. It's your biggest gap
> versus a senior backend role. Alternative: /dojo:refresh due (9 items).
```

### Learning one concept
```
/dojo:sensei learn Facade pattern, applied to my Rails app
```
**Expect:** a question before any explanation, the contrast with Adapter and a service object, verified links, a small TDD exercise in your own code, and the concept back in your review queue in 1, 3 and 7 days.

### Learning a stack you don't know
```
/dojo:sensei plan Learn Go for backend services
```
**Expect:** Go starts at white belt, your profile stays on Rails, and every idea is bridged to what you know ("Go interfaces are satisfied implicitly, like duck typing in Ruby, but checked at compile time"), with false friends pointed out.

### From idea to building it
```
/dojo:spark idea A tool that helps small restaurants predict ingredient orders
/dojo:spark update 5 of 8 owners order daily by WhatsApp and waste 10% of produce
/dojo:sensei plan RestockAI, using the brief at <link>
/dojo:sensei spinoff RestockAI
/dojo-restockai next
```
**Expect:** honest pushback on weak angles, verified competitors, an interview script and kill criteria; then a skill-gap pretest, a walking skeleton deployed in milestone 1, and a review card for your new `dojo-restockai` mentor.

### A bug you can't crack
```
/dojo:debug bug Tickets get assigned to two agents when they click at the same time
```
**Expect:** you reproduce it as a failing test with threads, list hypotheses with predictions, run experiments it names (a row lock, the logs, `EXPLAIN`), and fix it yourself. It never tells you the cause first. You close by explaining it like in a standup.

### A senior code review with a performance finding
```
/dojo:sensei check
```
**Expect:**
- **What fails:** `app/views/tickets/index.html.erb:12` calls `ticket.assignee.name` in a loop.
- **Why at scale:** 100 tickets = 101 queries; 1,000 = 1,001.
- **How to prove it:** a test with `assert_queries_count`, or `strict_loading` on the relation.
- **How to optimize:** `includes(:assignee)` first; a counter cache or caching only if needed, each with its trade-off and a verified Rails Guides link.
- **How to confirm:** the same test, now with a fixed number of queries.

It won't write the fix: you do, in a new TDD cycle.

### A security finding
```
/dojo:sensei security
```
**Expect:**
- **What fails:** `app/controllers/tickets_controller.rb:8` loads `Ticket.find(params[:id])`, not scoped to the current organization.
- **How it's exploited:** an agent from organization B changes the id in the URL and reads organization A's tickets.
- **How to prove it:** you design an integration test signed in as another organization's user that expects a 404, and watch it fail.
- **How to fix:** scope through the association (`Current.organization.tickets.find`) first, with its trade-off and a verified link to the Rails security guide (taken from your Security rules: Rails doc).
- **How to confirm:** the same test, now green, kept as a regression test.

The skills carry no security checklist of their own. Each project's check comes from two layers in [`security-rules/`](security-rules/README.md):
- **Project types** decide *what can go wrong*. A project can have several. Seeds: [web app](security-rules/types/web-app.md) (OWASP Top 10), [API](security-rules/types/api.md) (OWASP API Security Top 10), [mobile app](security-rules/types/mobile-app.md) (OWASP Mobile Top 10 and MASVS), [LLM features](security-rules/types/llm-features.md) and [AI agents](security-rules/types/ai-agents.md) (OWASP GenAI). Other types (a CLI, a gem, a desktop app, a data pipeline…) are built from the matching OWASP project or the platform's own guidance.
- **Your stack** decides *how each risk looks, is proved and is fixed*. That's a **Security rules: <stack>** doc in your Dojo index, shared by every project on that stack, seeded from [`security-rules/stacks/`](security-rules/stacks/) (today: [Rails](security-rules/stacks/rails.md)) or built from the official security docs, with every link opened. It holds only the stack's rules.

Each project doc gets a **Security** section: its types and stack docs (e.g. *web app + API + LLM features · Security rules: Rails*) and the project's own rules. And every finding you prove and fix gets an entry, written by you, in your **Security findings log**, one doc for all your projects: what failed, how it could be exploited, the test, the fix, and the **Rule I'll follow**. A rule that repeats is promoted to the stack doc or the project's Security section. An exploitable finding blocks the review.

The rest of the Dojo uses the same docs: `debug` treats a bug whose root cause is a security flaw as a finding (the exploit test is the regression test, and you write the log entry), `design` starts a design doc's security section from the project's Security section and stack docs, the hub lists the security docs in the Dojo index and asks for a **Rule I'll follow** in the retro, `belt` counts proven findings as evidence for security subskills, and `refresh` re-tests your rules. All of this applies only when the work produces software: learning French or marketing gets no security check.

### Refactors at the right moment
```
/dojo:sensei session Deskly API
```
**Expect:** no refactor talk while you're going for green (only a ⚠ line if something is insecure). Once you're green: *"What bothers you about this code now?"* You name the smell, then get at most two refactorings by name (e.g. Extract Method for the prompt building), each with its why: what it fixes, what it costs, when not to use it. You do them with the tests green. At the close you get up to 3 bigger refactors for the **Refactor backlog**, each with the trigger that makes it worth doing. `refactor` runs the Refactor step at any time, and `refactor backlog` shows that list.

### Understanding what's under the framework
```
/dojo:fundamentals start job queue on Postgres
/dojo:read read How does Solid Queue claim jobs?
```
**Expect:** you predict how it works, build it with TDD from the standard library, provoke two workers claiming the same job, fix it with `SKIP LOCKED`, then trace the real implementation and compare.

### Do I still remember SQL?
```
/dojo:refresh refresh SQL
```
**Expect:** a retention map like "joins solid, window functions shaky, **isolation levels: sure and wrong**", a refresh of only those points, and re-tests in 1, 3 and 7 days.

### Preparing for interviews
```
/dojo:interview plan Senior backend engineer, remote, March 2027
/dojo:interview stories
/dojo:interview behavioral
```
**Expect:** a weekly prep plan, STAR stories mined from your real decisions and bug journal, one question at a time, a 4-axis rubric and a retry on every weak answer.

### Planning a career roadmap
```
/dojo:roadmap new data engineering
```
Answer the intake in one message, for example:
- Goal: 8-week plan to get data engineering foundations and 2 portfolio projects (this is a test).
- Starting point: 5 years of Rails, basic SQL, never built a pipeline, Python is new.
- Time: 10 to 15 hours per week, starting Dec 28. Output: a private Notion draft.

**Expect:** a market table with dated, labeled sources, a priority matrix (Tier 1, 2, 3), projects that start from real problems companies documented (each with measurable criteria, a failure drill and a "what I could not reproduce" section), a calendar computed by script, one page per week with a Dojo session plan, and a verification report. Then register the roadmap in the Dojo index, run `/dojo:hub profile`, `/dojo:belt intake` and `/dojo:hub today`. Later: `/dojo:roadmap shift 2027-01-11`, `/dojo:roadmap extend DevOps`, `/dojo:roadmap update`.

### Where do my ideas and plans stand?
```
/dojo:spark ideas
/dojo:sensei list
```
**Expect:** two tables. Ideas by stage (e.g. "📄 Brief ready since Nov 3, never handed off: next `/dojo:sensei plan ..., using the brief at <link>`"), and learning requests by stage with progress (e.g. "🐢 Stalled 16 days: Learn Go, 4/12, resume with `/dojo:sensei session`"). Stages update on their own as you go: planning a brief marks the idea Planned, a spin-off marks it Building, a kill criterion marks it Killed. `/dojo:hub status` shows both at once, and the weekly retro asks you to resume, pause or drop anything stalled. To continue one, reply to `list` with its number (e.g. `1`), or run `/dojo:sensei session <topic or #>`; it opens with a short recap and warm-up questions.

### Picking up where you left off
```
/dojo:sensei list
```
```
> | # | Request | Type | Stage | Progress | Last session | Next step |
> |---|---|---|---|---|---|---|
> | 1 | Learn Go for backend services | plan | 🐢 Stalled | 4/12 | 16 days ago | Week 3: goroutines and channels |
> | 2 | Postgres row locking | learn | ▶ Active | 5/8 | 2 days ago | Break it on purpose |
```
```
1
```
```
> Resuming "Learn Go for backend services" (back to ▶ Active).
> Where you stopped: week 3, after the worker pool exercise. Next: goroutines and channels.
> Warm-up, no notes: what does `go func()` return, and how would you wait for 10 goroutines?
```
Or go straight there: `/dojo:sensei session 1` or `/dojo:sensei session Learn Go`.

### Seeing your progress
```
/dojo:belt grading
/dojo:belt compare
```
**Expect:** a table of baseline → now → target per area, a chart, the evidence behind each change, and 2 or 3 lines to reuse in interviews.

---

## What to expect

**It will:**
- Ask before explaining. You try first; failing first is part of the method.
- Ask one question at a time when guiding tests, debugging, designs and interviews.
- Verify every link before giving it.
- Push back on over-engineering, weak trade-offs, skipped tests, vague requirements and weak ideas.
- Tick progress only when it's real: applied, tested and explained by you.
- Hand you off to the right dojo with the exact command.

**It won't:**
- Write your code, tests, designs, CV, stories or posts. At most a full solution after you've tried and explicitly asked, which you then explain back.
- Approve work with red tests.
- Invent experience, metrics, competitors or facts.
- Give financial, medical, legal or tax advice.
- Flatter you. Progress gets one line of celebration; weak work gets honest reasons.

**If it feels off:** say "this is too easy, skip the basics" or "I'm lost", and it changes level and angle. Short on time? `/dojo:refresh due` or `/dojo:hub` instead of skipping days.

---

## A typical week

| Day | Activity | Time |
|---|---|---|
| Mon | `/dojo:hub` → project session (`/dojo-<project> next`, or `/dojo:sensei list` and pick one by number) | 90 min |
| Tue | `/dojo:refresh due` or `/dojo:fundamentals next` | 15 to 60 min |
| Wed | Project session | 90 min |
| Thu | `/dojo:read` or `/dojo:sensei learn` on something that came up | 45 min |
| Fri | Project session | 90 min |
| Sat | `/dojo:teach` (a TIL) or `/dojo:interview behavioral` | 30 to 45 min |
| Sun | `/dojo:hub retro` | 20 to 30 min |

Bugs and designs happen when needed: `/dojo:debug` after about 15 minutes stuck, `/dojo:design doc` before any big feature. Once a month: `/dojo:belt update`, and a look at `/dojo:spark ideas` to promote, pause or kill parked ideas. New idea mid-week? `/dojo:spark park <idea>`.

---

## Defaults and the profile

Out of the box, the examples use **English as the learning language** and **Ruby on Rails with built-ins before gems**. Nothing is locked to them: set your profile with `/dojo:hub profile` and every skill adapts its language, examples, tools and career advice to you.

- **Languages:** sessions run in the language you want to learn and work in, with short clarifications in your native language when you're stuck, and optional language coaching at the end.
- **Stack:** every skill includes a **Stack equivalents** table for Rails, Django, Laravel, Node, Spring Boot, Go and .NET, so the translation is consistent instead of improvised. For other stacks, it builds the same table from the official docs.
- **Per project:** a different stack for one MVP or plan ("build this in Go", "teach me Python") wins over the profile for that work only. A stack you don't know yet is taught as new, using what you already know as a bridge.
- **Goals and market:** interview prep, CV review and negotiation follow your target role and market, local, remote or abroad.
- **Non-technical topics** ignore the stack entirely.

## Which model to use

The skills don't depend on a specific model, and none of them is tied to one. These are practical suggestions from using the Dojo, not tested benchmarks; model names change, so use the closest equivalent in your plan.

- **Default: a balanced, mid-tier model** (for example Sonnet). It is enough for `hub`, `sensei`, `refresh`, `read`, `debug` and `teach`.
- **Step up to the strongest model you have** (for example Opus) for work that rests on judgment: `design` (ADRs and system design), `interview` mocks, and reviews of milestone repos or security findings. A weaker model is more likely to give generic feedback or to hand over the answer too early.
- **A small, fast model** (for example Haiku) is fine for short recall checks such as `refresh quick`. Avoid it for debugging or design, where it is easier to skip the rule of not solving it for you.
- **A quick test:** if in a session the model gives you the solution before you tried, or recommends links it never opened, switch to a stronger model. Those two rules (you do the work, verified links only) are the first to break on a weak model.

## Requirements

- Claude with skills enabled (claude.ai with code execution, or Claude Code).
- A docs tool available to Claude (for example Claude's built-in docs) for plans, logs and the Dojo index. Without it, the skills fall back to asking you to keep notes, and lose some continuity between sessions.

## Contributing

Issues and pull requests are welcome: new topic adaptations, stack translations, better questions, bug reports from real sessions. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE)
