# Git, commits and pull requests

- **Do not commit unless asked.** Make changes locally and let the user look at them first.
- **Do not push until the user says so.** A request such as "push it" or "open a PR" is the
  go-ahead; "add this" or "fix this" is not. Pushing to the user's own fork is fine after
  that go-ahead.
- **Never push to an upstream or organization repository yourself.** For tags, releases or
  pushes there, do the preparation and checks, then give the user the exact commands to run.
- **Sign off every commit:** use `git commit -s -m "..."`, also for amends, and also in
  commit commands you give the user.
- **Check what is staged before each commit.** Run `git status --short` or
  `git diff --cached --stat`, and add paths explicitly instead of a blind `git add -A`.
  Remove build output such as `__pycache__` first.
- **No people's names in pull request text, commit messages or files.** Do not write "X asked
  for this". Describe what the change does and why.
- **Ask before reusing code across components.** If a plan copies or shares code from another
  component or project, say so and wait for a yes. Never write provenance notes such as
  "ported from X" or "same as the Y version" in code, comments or docs.
