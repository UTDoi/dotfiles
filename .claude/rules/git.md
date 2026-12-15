# Git workflow

## Stacked PRs

- After the lower PR is squash-merged, rebase the upper PR onto master as one commit and push with `--force-with-lease`. Delete the "Stacked on #N" line from its body.
- For all other updates, use merge. Do not rebase the upper PR each time the lower PR changes.
- Reason: each force push adds a line to the PR timeline that cannot be removed. Many such lines are noise for reviewers.

## Force push

- Rebase the upper PR only when the lower PR's fixes are done, when the lower PR is merged, or when the upper PR itself changes. Push many small amends as one push.
- If Auto-fix is on for a PR, fix it with a new commit, not a force push.
- If a force push is necessary, ask the user first.

## Fetch

- Do not run `git fetch --depth=N` in a repository or its worktrees. Worktrees share `.git`, so this makes the whole repository shallow. To test CI scripts, clone a separate copy.
- Fetch before you push. The user also pushes to the same branches.

## Commands that the git-guard hook blocks

- The hook blocks the deletion of remote branches and tags. Ask the user to delete them, and do not try another way. If the user does not ask, keep remote branches.
- The hook blocks a command that has both a push and "master" (also `origin/master` and `--base master`). Run commit or rebase and push as separate commands.
