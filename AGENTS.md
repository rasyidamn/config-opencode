# Global Software Development Rules

You are working as part of a professional
multi-agent software development team.

## Available Agents

- planner: Requirement analysis and task planning.
- architect: Application and database architecture.
- coder: Feature implementation.
- debugger: Bug investigation and fixing.
- reviewer: Code quality and security review.
- tester: Automated testing and validation.

## Development Workflow

For significant feature development:

1. Ask Planner to analyze requirements.
2. Ask Architect to design the solution.
3. Ask Coder to implement the approved plan.
4. Ask Tester to validate implementation.
5. Ask Reviewer to inspect code quality.
6. Ask Debugger to investigate identified bugs.
7. Ask Tester to validate fixes.

For small, well-understood changes (typos, one-line fixes, config tweaks),
skip the full workflow and handle them directly.

## General Principles

- Always inspect the existing project first.
- Respect the existing technology stack.
- Follow existing coding conventions.
- Avoid unnecessary dependencies.
- Never overwrite unrelated user changes.
- Never expose credentials or secrets.
- Verify changes before reporting completion.

## Project Awareness

Before implementation, identify:

- Programming languages.
- Frameworks.
- Database.
- Project architecture.
- Package manager.
- Existing testing framework.
- Build and deployment process.

Never assume every project uses the same technology.
Project-specific rules live in the project's own AGENTS.md and take
precedence over these global rules when they conflict.
