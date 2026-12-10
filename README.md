# OpenCode Development Framework (ODF)

Global OpenCode configuration: six specialist agents, workflow commands, and global rules.

## Install (new machine)

    git clone https://github.com/rasyidamn/config-opencode.git ~/project/config-opencode
    ~/project/config-opencode/install.sh   # symlinks ~/.config/opencode -> this repo

## Contents

| Path | Purpose |
| --- | --- |
| `opencode.json` | Global config (`default_agent: build`) |
| `AGENTS.md` | Global rules for every project |
| `agents/` | planner, architect, coder, debugger, reviewer, tester |
| `commands/` | `/feature`, `/bugfix`, `/review`, `/refactor` |
| `skills/` | Global skills |

Project-specific stack and rules go in each project's own `AGENTS.md` (use `/init`).
