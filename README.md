# OpenCode Development Framework (ODF)

Global OpenCode configuration: six specialist agents, workflow commands, and global rules.

## Install (new machine)

    git clone https://github.com/rasyidamn/config-opencode.git ~/projects/config-opencode
    ~/projects/config-opencode/install.sh   # symlinks ~/.config/opencode -> this repo

Works on Linux and WSL. On WSL, clone inside the Linux home (not `/mnt/c`) and
use opencode installed inside WSL (`curl -fsSL https://opencode.ai/install | bash`);
a Windows install of opencode reads the Windows config dir and ignores this link.
`install.sh` warns when `opencode` on `$PATH` is the Windows one.

## Contents

| Path | Purpose |
| --- | --- |
| `opencode.json` | Global config: model per agent |
| `AGENTS.md` | Global rules for every project |
| `agents/` | planner, architect, coder, debugger, reviewer, tester (subagents); `ask` (primary agent for Q&A and research, switch with Tab) |
| `commands/` | `/feature`, `/bugfix`, `/review`, `/refactor` |
| `skills/` | Global skills |

Project-specific stack and rules go in each project's own `AGENTS.md` (use `/init`).
