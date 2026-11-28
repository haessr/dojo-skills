# Changelog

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
