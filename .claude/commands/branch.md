---
description: Create a workflow branch named <type>/<summary>
argument-hint: <type> <short summary> (e.g., feat dark mode logo)
---

# Create a Workflow Branch

Create a branch named `<type>/<kebab-summary>` on a clean, up-to-date `main`. This project has no
ticket tracker: the branch name is the only label the work carries.

## Arguments

$ARGUMENTS: a type and a short summary, e.g. `feat dark mode logo`, or just a summary.

Types (they match the Conventional Commits types this repo uses):

| Type       | For                                                    |
|------------|--------------------------------------------------------|
| `feat`     | a new feature or section of the site                   |
| `fix`      | a bug fix                                              |
| `chore`    | housekeeping: deps, config, content tweaks, deploy     |
| `refactor` | a restructure with no behaviour change                 |
| `docs`     | README or other docs                                   |
| `spike`    | a throwaway investigation                              |

If the type is missing or not in the table, ask for one and stop.

## Step 1: Check for Uncommitted Changes

```bash
git status --porcelain
```

**If there are uncommitted changes:** ask the user to commit, stash or discard them. **STOP and wait.**

## Step 2: Ensure We're on Main

```bash
git branch --show-current
```

If not on `main`, ask: `Currently on '<branch-name>'. Switch to main to create the new branch? (y/n)`
**STOP and wait.** If the user declines, stop. Otherwise `git checkout main`.

## Step 3: Get Latest Main

```bash
git pull origin main
```

If the pull fails, tell the user and stop.

## Step 4: Generate the Branch Name

1. Convert the summary to kebab-case: lowercase, spaces and special characters to hyphens, no
   consecutive hyphens.
2. Combine: `<type>/<kebab-summary>` (e.g. `feat/dark-mode-logo`).
3. Truncate to 60 characters (don't cut mid-word). The name must match `OWNED_BRANCH` in
   `.claude/scripts/owned-branch.sh`, or the commit guard and the push script refuse it.

```
Branch name: <generated-name>
Create this branch? (y, or type a different name)
```

**STOP and wait for confirmation or an alternative.**

## Step 5: Create and Check Out

```bash
git checkout -b <branch-name>
```

```
Branch '<branch-name>' created from latest main. You're ready to start work.
```

## Rules

- NEVER create a branch with uncommitted changes
- NEVER switch branches without user confirmation
- Always pull latest main before branching
- Always confirm the branch name with the user before creating
