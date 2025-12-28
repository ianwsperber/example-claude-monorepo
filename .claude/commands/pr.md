---
allowed-tools: Bash(git --version), Bash(git rev-parse:*), Bash(git status:*), Bash(git log:*), Bash(git branch:*), Bash(git diff:*), Bash(git checkout:*), Bash(git push:*), Bash(gh --version), Bash(gh pr create:*)
description: Create a Github pull request for the current branch. Requires Github CLI (`brew install gh`)
---

Generate a Pull Request description for the current set of changes. Use git to understand what work has been done since main. Produce a concise, copyable description that we may provide to Github for a future reviewer.

## Steps

0. Assume `git` and `gh` are installed. If you discover they are not, abort the process and notify the user.
1. Ensure you are on a branch other than `main`. If not, create a new branch
2. Ensure all local commits are pushed to the remote branch
3. Review the changes made since `main`and prepare a pull request description
4. Use the Github CLI to create a new pull request. Provide a semantic title; always start with the ticket if one is included in the current branch. Add a helpful description based on your learnings in step 3.

   Example:

   ```sh
   gh pr create --title "MVP-1 Project Setup" --body "MY AWESOME DESCRIPTION"
   ```

5. AS SOON AS THE PR IS CREATED, notify the user that the PR has been created and that they should write back once the PR is ready to be merge. STOP. EXIT THINKING.
6. Upon user approval, merge the PR

   Example:

   ```sh
   gh pr merge --squash --delete-branch
   ```

Done!
