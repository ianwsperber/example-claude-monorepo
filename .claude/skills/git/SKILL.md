---
name: git
description: Assistance with our organization's git workflows. Use when asked to execute git commands, particularly when working with git submodules
---

## Git submodules

The `./projects` directory contains several git submodules. Below are instructions for working with them.

### Updating git submodules

Install submodules recursively using:

```
git submodule update --init --recursive
```

### Adding a new git submodule

To add a new git submodule to the repository:

```
git submodule add <repository-url> <path>
```

Example:

```
git submodule add git@github.com:username/repo.git projects/examples/repo-name
```

**Important:** The remote repository must have at least one commit before adding it as a submodule. If the repository is empty, you'll get a "fatal: You are on a branch yet to be born" error.

If you encounter this error:

1. Navigate to the submodule directory: `cd <submodule-path>`
2. Create an initial commit:
   ```
   git checkout -b main
   echo "# Repository Name" > README.md
   git add README.md
   git commit -m "Initial commit"
   git push -u origin main
   ```
3. Return to the root: `cd <back-to-root>`

After adding a submodule, commit the changes:

```
git add .gitmodules <submodule-path>
git commit -m "Add <submodule-name> as a submodule"
```

### Ignoring changes in submodules

**Important:** This monorepo is configured to ignore all changes within submodules. The parent repository does not track uncommitted changes or new commits in submodules.

To configure this for a submodule, add `ignore = all` to the submodule entry in `.gitmodules`:

```
[submodule "projects/examples/repo-name"]
    path = projects/examples/repo-name
    url = git@github.com:username/repo.git
    ignore = all
```

This ensures that:

- Uncommitted changes within submodules are ignored by `git status`
- New commits in submodules are not tracked by the parent repo
- Each submodule is managed independently within its own repository

## Pull Requests

Execute our custom `/pr` command to generate pull requests for current branch.
