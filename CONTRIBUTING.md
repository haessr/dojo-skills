# Contributing

Thanks for helping improve the Dojo.

## Good contributions

- **Bug reports from real sessions:** what you ran, what the skill did, what you expected. Paste the relevant part of the conversation.
- **Stack translations:** better equivalents of the Rails examples for Django, Laravel, Spring, Go, Node and others.
- **Security rules seeds:** a `security-rules/<stack>.md` for a new stack, with the same 12 categories and row format as [`security-rules/rails.md`](security-rules/rails.md), a Stack line with versions, a scanners table, and only links you opened.
- **Topic adaptations:** how a skill should behave for a domain it doesn't cover well yet.
- **Better questions:** sharper Socratic questions, rubrics or exercises.

## The website

The site is a single self-contained page, `docs/index.html`, published by GitHub Pages from the `docs/` folder of `main`. Keep it in sync when commands or skills change.

## Rules for changes to skills

1. Keep the core rule: **the user does the work.** No change should make a skill write the user's code, tests or text by default.
2. Keep every skill self-contained, and keep the **Dojo ecosystem** and **User profile** sections identical across skills.
3. Keep `description` in the frontmatter under 200 characters (a claude.ai limit) and specific about when to use the skill.
4. Run the checks before opening a pull request:
   ```bash
   claude plugin validate ./plugins/dojo:hub
   claude plugin validate .
   ./scripts/build-zips.sh
   HOME=$(mktemp -d) ./scripts/install-claude-code.sh   # then check: HOME=<same dir> claude plugin details dojo
   ```
5. Add a line to `CHANGELOG.md`.
