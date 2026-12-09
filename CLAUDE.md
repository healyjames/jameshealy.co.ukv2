# jameshealy.co.uk

James Healy's personal site: a single page (`src/pages/index.astro`) built with Astro 4, React islands
(`src/components/**/*.tsx`), Tailwind and daisyUI (light and dark theme). It deploys to Netlify on
every merge to `main`. There are no previews or dev site, and no tests, lint or formatter.
`npm run build` (`astro check && astro build`) is the only automated check.

## Gotchas

- `output: "server"` with the Netlify adapter (`astro.config.mjs`). `amplify.yaml` and the
  `Dockerfile` (which expects the Node adapter's `dist/server/entry.mjs`) predate the move to Netlify
  and are stale.
- `@rollup/rollup-linux-x64-gnu` in `optionalDependencies` fixes the Netlify Linux build. Don't
  remove it, even though it does nothing on Windows.
- `.vscode/` is gitignored.

## Working agreements

- **Approval means commit.** When the developer approves a stop (`/next`, "approved", "go"), commit
  each subtask's files, staged by name (never `git add -A`), under its title in Conventional Commits
  format (`feat: …`, `fix: …`, `chore: …`). Never amend or force-push.
- **No apostrophes anywhere in a commit message** (title or body): write "do not", "the site logo".
  The commit guard refuses them.
- **Commit only on a branch the workflow owns**: one `/begin` or `/branch` created, or one matching
  `<type>/<summary>` (type: feat, fix, chore, refactor, docs, spike). Never on `main` or a branch
  the developer named outside the pattern: stop and suggest a correctly named branch instead.
- **Push only through `.claude/scripts/push-branch.sh`**, and only after the developer says yes to a
  workflow step that pushes (`/pr` asks once: "The current work is not pushed. Approve to push and
  open the PR?"). Any other push goes through the permission prompt.
- Never fetch or read **production** secret values (dev/test only); adding secrets to any
  environment is fine.
- The **work folder** is `.claude/temp/work/<slug>/` (research, plan and status for one piece of
  work). **The proof folder** is its `proof/`. Other ephemeral files live in `.claude/temp/`.
  `/clean-up` keeps one record per finished piece of work in `.claude/temp/complete/<slug>.md`. To
  find past work, search there first (the `clean-up` skill's Finding old work).
- If the user keeps asking for the same step, or keeps adding the same acceptance criterion, suggest
  `/customize` to encode it as a new or updated skill.
- When the user shares a resource you build from (a blog, doc, or someone's file), apply the
  `attribution` skill. Offer to list it as attribution, a resource, or neither, and offer to trace it
  to its origin.

## Forge Workflow

The review, security, testing, planning and performance rubrics live in `.claude/skills/`. The
project config is @.claude/docs/workflow-config.md.

- Start work: `/begin <task>` (or `/branch <type> <summary>` first), then `/next` through the
  subtasks, `/signoff`, and `/pr`. `/workflow` lists every command.
- Run the site: `npm run dev` (http://localhost:4321).
- Work folders: `.claude/temp/work/<slug>/`. Worktrees: `.claude/worktrees/`.
