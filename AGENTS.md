# Example Claude Monorepo

## Layout

Our monorepo follows the below directory structure.

```
.claude/
.thoughts/                             # Repo-level folder for interactions with AI coding agents
├── TECH-1/                            # Individual task (ticket ID)
│   ├── PRD.md                         # Product requirements document
│   ├── Plan.md                        # Implementation plan (AI-generated)
│   └── Updates.md                     # Progress updates during implementation
└── BLOG.md                            # Standalone documents (optional)
projects/                              # All projects
└── Project A/                         # Example project
    ├── README.md                      # Project A overview
    ├── Project A - Repo 1/            # Git submodule
    │   ├── README.md                  # Repo-specific documentation
    │   └── .thoughts/
    │       └── TECH-1/                # Individual task
    │           ├── PRD.md             # Product requirements document
    │           ├── Plan.md            # Implementation plan (AI-generated)
    │           └── Updates.md         # Progress updates during implementation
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
