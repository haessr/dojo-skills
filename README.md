# The Dojo

**Skills for learning and building by doing, with a guide at your side instead of someone who does it for you.**

AI can write the code for you. That's exactly why fundamentals matter more than ever. The Dojo is a set of 11 skills for Claude where **you** write the code, the tests, the designs and the posts, and Claude acts like a sensei: it asks, hints, reviews, and points you to verified sources. It never hands you the answer before you've tried.

It works for technical topics (software, system design, DevOps, AI engineering) and non-technical ones (languages, marketing, trading, a new business domain like logistics or healthcare).

---

## The skills

| Skill | What it does |
|---|---|
| `dojo` | **Hub.** Sets your profile, shows status across all your plans, recommends what to do today, routes you to the right dojo, runs your weekly retro. |
| `dojo-belt` | **Skill map with belts.** An intake exam of your domains and technologies, self-assessment checked against evidence, gaps versus your target role, evidence-based promotions, and baseline vs now. |
| `dojo-spark` | **Idea → MVP brief.** Brainstorms angles, checks competitors, designs cheap validation tests, cuts scope to one core loop. |
| `dojo-sensei` | **Mentor for any topic.** Focused deep dives, multi-week plans with a deliverable project, plans from an MVP brief, and dedicated project mentors (spin-offs). |
| `dojo-refresh` | **Do I still remember it?** Diagnoses what's solid, shaky or forgotten, refreshes only the weak points, schedules re-tests. |
| `dojo-debug` | **Debugging coach.** Scientific method: read the error, reproduce, hypothesize, experiment, root cause, fix with a test. You find the bug. |
| `dojo-fundamentals` | **Build your own X.** HTTP server, job queue, ORM, cache, RAG, agent loop, with the standard library, then compared with the real thing. |
| `dojo-read` | **Code reading.** Predict, map, trace one path through a real codebase, and answer why-questions. |
| `dojo-design` | **Design docs, ADRs and system design practice.** Requirements with numbers, options, failure modes, trade-offs. |
| `dojo-teach` | **Learn by teaching.** You write the post, README or talk; it outlines with questions, plays a confused reader and coaches your writing. |
| `dojo-interview` | **Interview coach.** Story bank from your real work, behavioral, technical, live-coding and system design mocks, CV review, negotiation practice. |

Plus an example of a project mentor in [`examples/dojo-deskly`](examples/dojo-deskly/SKILL.md): what `dojo-sensei spinoff` generates for a long project.

### Shared rules

- **You do the work.** Code, tests, designs, stories and posts are yours.
- **Evidence first.** A test, a question or a criterion before the work; you try before you're taught.
- **Tiered hints.** Concept → concrete → fragment with gaps → full solution only after you've tried and asked.
- **Verified links only.** Every resource is opened before it's recommended.
- **Docs are memory.** Plans, briefs and logs live in docs, indexed in a **Dojo index**, so every session can start in a new chat.
- **Your profile and Skill map adapt everything.** Learning language, stack, career goal, market, and what you already know.

---

## Install

### Claude Code

Two options. Pick one, not both (with both, every skill shows up twice).

**Option A: personal skills, no prefix (recommended for daily use).** You run them as `/dojo`, `/dojo-sensei`, `/dojo-debug`...

```bash
git clone https://github.com/haessr/dojo-skills.git
cd dojo-skills
./scripts/install-claude-code.sh
```

The script symlinks each skill into `~/.claude/skills/`, so `git pull` updates them. Options: `--copy` (copy instead of symlink), `--project` (install into `./.claude/skills` of the current repo, to share with a team), `--force` (replace existing skills with the same name), `--uninstall`. Start a new Claude Code session after installing.

**Option B: plugin marketplace, with prefix.** Updates come through `/plugin`, and the commands carry the plugin name: `/dojo:dojo`, `/dojo:dojo-sensei`, `/dojo:dojo-debug`...

```bash
claude plugin marketplace add haessr/dojo-skills
claude plugin install dojo@dojo-skills
```

The skills' own text refers to each other without the prefix (`/dojo-sensei`); with the plugin, read it as `/dojo:dojo-sensei`.

To try it without installing anything: `claude --plugin-dir ./plugins/dojo`.

### claude.ai (web, desktop and mobile apps)

1. Download the zips from the [latest release](../../releases), or build them yourself:
   ```bash
   ./scripts/build-zips.sh   # writes one zip per skill to dist/
   ```
2. In Claude, go to **Customize > Skills**, upload each zip, and make sure the skill is enabled. Skills require code execution to be turned on in your settings.
3. Upload at least `dojo` and `dojo-sensei`; add the others as you need them.

---

## Quick start

1. **Set your profile:**
   ```
   /dojo profile
   ```
   Your native language, the language you want to learn and work in, your stack, career goal, target market and weekly hours. Every dojo reads it.
2. **Map what you know (45 to 60 minutes, once):**
   ```
   /dojo-belt intake
   ```
   Belts per area, verified with questions and small exercises, and your gaps versus your target role. Every dojo uses it to personalize, and `/dojo-belt compare` shows your progress from this baseline.
3. **Ask what to do today:**
   ```
   /dojo
   ```
4. **Start learning something:**
   ```
   /dojo-sensei learn Facade pattern
   /dojo-sensei plan logistics fundamentals for a software engineer
   ```
5. **Or start from an idea:**
   ```
   /dojo-spark idea A tool that helps small restaurants predict ingredient orders
   ```

The full guide, with every command and 20 use cases, is in **[docs/GUIDE.md](docs/GUIDE.md)**.

---

## How a project flows

```
idea ─► /dojo-spark ─► MVP brief ─► /dojo-sensei plan ─► /dojo-sensei spinoff ─► /dojo-<project> next
                                                                                       │
             side dojos when the work calls for them:  design · debug · fundamentals · read · refresh
                                                                                       │
                                                            /dojo-teach ─► /dojo-interview
```

---

## Defaults and the profile

Out of the box, the examples use **English as the learning language** and **Ruby on Rails with built-ins before gems**. Nothing is locked to them: set your profile with `/dojo profile` and every skill adapts its language, examples, tools and career advice to you.

- **Languages:** sessions run in the language you want to learn and work in, with short clarifications in your native language when you're stuck, and optional language coaching at the end.
- **Stack:** every skill includes a **Stack equivalents** table for Rails, Django, Laravel, Node, Spring Boot, Go and .NET, so the translation is consistent instead of improvised. For other stacks, it builds the same table from the official docs.
- **Per project:** a different stack for one MVP or plan ("build this in Go", "teach me Python") wins over the profile for that work only. A stack you don't know yet is taught as new, using what you already know as a bridge.
- **Goals and market:** interview prep, CV review and negotiation follow your target role and market, local, remote or abroad.
- **Non-technical topics** ignore the stack entirely.

## Requirements

- Claude with skills enabled (claude.ai with code execution, or Claude Code).
- A docs tool available to Claude (for example Claude's built-in docs) for plans, logs and the Dojo index. Without it, the skills fall back to asking you to keep notes, and lose some continuity between sessions.

## Contributing

Issues and pull requests are welcome: new topic adaptations, stack translations, better questions, bug reports from real sessions. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE)
