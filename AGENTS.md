# Example Claude Monorepo

## Layout

Our monorepo follows the below directory structure.

```
.claude/
.thoughts/                             # Repo-level folder for interactions with AI coding agents
├── Completed/                         # Completed tasks
└── Reference/                         # Reference documents to onboard developers and AI agents
projects/                              # All projects
└── Project A/                         # Example project
    ├── README.md                      # Project A overview
    ├── Project A - Repo 1/            # Git submodule
    │   ├── README.md                  # Repo-specific documentation
    │   └── .thoughts/
    │       └── TECH-1/                # Individual task
    │           ├── TECH-1 PRD.md      # Product requirements document. Typically written by product and/or engineering, with possible AI assistance
    │           ├── TECH-1 Plan.md     # Implementation plan. Typically written by AI agent.
    │           └── TECH-1 Updates.md  # Updates made for each completed step of an implementation
    └── Project A - Repo 2/            # Git submodule
        ├── README.md                  # Repo-specific documentation
        └── .thoughts/
shared/                                # Shared code not suitable for any git submodule
AGENTS.md
CLAUDE.md                              # Symlink to AGENTS.md
README.md
```

## Important Facts

- My favorite color is chartreuse
