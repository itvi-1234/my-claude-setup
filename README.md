# My Claude Code setup

Rules, skills, plugins and small tools that make Claude Code work the way I like. Install
them with one script.

## What you get

| Part | Where it goes | What it does |
| --- | --- | --- |
| [rules/](rules/) | `~/.claude/rules/` | Standing instructions that load in every project: check before answering, plan before writing, no hardcoded values, git and pull request habits, how to write for other people |
| [skills/](skills/) | `~/.claude/skills/` | systematic-debugging, receiving-code-review, verification-before-completion |
| [plugins.txt](plugins.txt) | installed with `claude plugin install` | claude-code-setup and engineering |
| [bin/agent-log](bin/agent-log) | `~/.local/bin/` | Shows live what each agent of a running workflow is doing |

## Install

### 1. Check what you need

- [Claude Code](https://code.claude.com/docs), installed and logged in. The `claude` command
  is enough, or the VS Code extension: the script finds the copy inside the extension when
  `claude` is not on your `PATH`.
- `git`, `curl` and `python3`.
- Linux or macOS (the script is a Bash script).

### 2. Get the repository and run the script

```sh
git clone https://github.com/itvi-1234/my-claude-setup.git
cd my-claude-setup
./install.sh
```

The script:

1. adds the marketplace of each plugin in [plugins.txt](plugins.txt) and installs the plugin
2. copies the rules to `~/.claude/rules/`
3. copies the skills to `~/.claude/skills/`
4. copies the tools in [bin/](bin/) to `~/.local/bin/`

It never overwrites a file that already exists with other content. In a terminal it asks
first and keeps the old file as `<file>.bak`. Without a terminal it skips the file and lists
it at the end. If you use `CLAUDE_CONFIG_DIR`, the rules and skills go there instead of
`~/.claude`.

### 3. Put ~/.local/bin on your PATH (only if the script says so)

```sh
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc   # or ~/.zshrc
source ~/.bashrc
```

### 4. Start a new Claude Code session

Rules and skills load when a session starts, so close any open session and start a new one.

### 5. Check that everything is there

```sh
claude plugin list               # claude-code-setup and engineering are enabled
ls ~/.claude/rules ~/.claude/skills
agent-log --list                 # works once ~/.local/bin is on your PATH
```

Inside Claude Code:

- `/memory` lists the rule files that are loaded.
- `/plugin` shows the installed plugins.
- `/mcp` shows the connectors.

### 6. Log in to the connectors you want

The engineering plugin adds connectors such as Slack, Linear, Atlassian, Notion, PagerDuty and
Datadog. They need your own login. Run `/mcp` in Claude Code, pick a connector and log in.
Skip the ones you do not use.

## Use agent-log

While a workflow runs, open a second terminal and run:

```sh
agent-log          # follow the newest workflow: each agent's tool calls, live
agent-log -a       # also show what the agents write
agent-log --list   # list recent workflows
```

Press Ctrl+C to stop.

## Update

```sh
git pull
./install.sh
```

## Remove

- Rules: delete the `my-setup-*.md` files in `~/.claude/rules/`.
- Skills: delete their folders in `~/.claude/skills/`.
- Plugins: `claude plugin uninstall <name>`.
- Tools: delete them from `~/.local/bin/`.

## Change what is installed

- Add or remove a plugin: edit [plugins.txt](plugins.txt). Each line is the GitHub repository
  of a marketplace and the plugin name. The script reads the marketplace name from that
  repository.
- Add a rule: add a Markdown file to [rules/](rules/). A file without `paths` frontmatter
  loads in every project. See [rules in the Claude Code docs](https://code.claude.com/docs/en/memory.md).
- Add a skill: add a folder with a `SKILL.md` to [skills/](skills/).

## What is not included

- Memory. Claude Code keeps memory per project, so it does not move to another machine.
- Connectors from a claude.ai account (such as Canva or Notion). Connect them in your own
  account.
- Model and effort settings. Choose your own.

## Credits

- **Skills.** The three skills in [skills/](skills/) (systematic-debugging,
  receiving-code-review and verification-before-completion) come from
  [superpowers](https://github.com/obra/superpowers) by Jesse Vincent. They are under the MIT
  license in [skills/LICENSE](skills/LICENSE). receiving-code-review and
  verification-before-completion are unchanged. systematic-debugging has three small changes so
  that it works without the rest of superpowers: it no longer points to the
  superpowers:test-driven-development and superpowers:verification-before-completion skills,
  and one cross-reference inside the skill names its section differently.
- **Plugins.** The plugins in [plugins.txt](plugins.txt) are made by Anthropic and are not
  copied into this repository. install.sh installs them from their own marketplaces:
  claude-code-setup from [claude-plugins-official](https://github.com/anthropics/claude-plugins-official)
  and engineering from [knowledge-work-plugins](https://github.com/anthropics/knowledge-work-plugins).
  Their own licenses apply.

## License

The skills in [skills/](skills/) are under the MIT license in [skills/LICENSE](skills/LICENSE).
