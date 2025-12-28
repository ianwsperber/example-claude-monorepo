# example-claude-monorepo

A demonstration monorepo showing how to organize AI-assisted development workflows using Claude Code with Git submodules.

## Repository Structure

```
.claude/                               # Claude Code configuration
.thoughts/                             # AI agent interaction artifacts
projects/                              # All projects
└── examples/
    ├── example-claude-submodule/      # Git submodule
    ├── example-claude-submodule-backend/   # Git submodule (Express.js)
    └── example-claude-submodule-frontend/  # Git submodule (Next.js)
shared/                                # Shared code
AGENTS.md                              # AI agent instructions
```

## Getting Started

Clone with submodules:

```bash
git clone --recurse-submodules git@github.com:ianwsperber/example-claude-monorepo.git
```

Or if already cloned:

```bash
git submodule update --init --recursive
```

## Submodules

- [example-claude-submodule](https://github.com/ianwsperber/example-claude-submodule)
- [example-claude-submodule-backend](https://github.com/ianwsperber/example-claude-submodule-backend)
- [example-claude-submodule-frontend](https://github.com/ianwsperber/example-claude-submodule-frontend)

## License

MIT License - see [LICENSE](LICENSE) for details.
