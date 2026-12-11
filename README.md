# OpenCode Development Framework (ODF)

Global OpenCode configuration: six specialist subagents, a `chat` agent for Q&A,
workflow commands, and global rules.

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
| `agents/` | planner, architect, coder, debugger, reviewer, tester (subagents); `chat` (primary agent for Q&A and research) |
| `commands/` | `/feature`, `/bugfix`, `/review`, `/refactor` |
| `skills/` | Global skills |

## Agents

| Agent | Kind | Model | Use for |
| --- | --- | --- | --- |
| `build` | primary (built-in) | `glm-5.3` | Coding; runs the team workflow |
| `plan` | primary (built-in) | `glm-5.3` | Planning without editing files |
| `chat` | primary | `kimi-k3` | Q&A and research; cannot edit files or run shell |
| `planner` | subagent | `glm-5.3` | Requirements and task plan |
| `architect` | subagent | `gemini-4-argon` | Design, schema, API contracts |
| `coder` | subagent | `glm-5.3` | Implementation |
| `debugger` | subagent | `deepseek-v4-pro` | Root cause and minimal fix |
| `reviewer` | subagent | `kimi-k3` | Read-only code review |
| `tester` | subagent | `glm-5.3` | Writing and running tests |

All models are `opencode-go/...`. For a `chat` answer that must be accurate,
switch to `gemini-4-argon` for that session with `/models`.

## Usage

- **Tab** / **Shift+Tab** cycles primary agents: `build` → `plan` → `chat`.
  Start directly in one with `opencode --agent chat`.
- Call a subagent by mentioning it: `@reviewer check src/auth`.
- Workflow commands, run from `build`:
  - `/feature <description>`: planner → architect (if needed) → coder → tester → reviewer
  - `/bugfix <issue>`: debugger → tester → reviewer
  - `/refactor <target>`: behavior-preserving refactor with baseline tests
  - `/review [paths]`: reviewer on the current git diff (or the named files)
- `AGENTS.md` workflow applies only to software tasks; general questions are
  answered directly.

## Update

    git -C ~/projects/config-opencode pull

The config is a symlink, so changes apply the next time opencode starts.

Project-specific stack and rules go in each project's own `AGENTS.md` (use `/init`).
