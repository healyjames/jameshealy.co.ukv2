# jameshealy.co.uk

James Healy's personal site: a single static page (`src/pages/index.astro`) built with Astro 7,
Tailwind 4 and daisyUI 5 (one custom light theme, `jameshealy`, in `src/styles/global.css`) and
self-hosted Google Sans (`public/fonts/`, preloaded in `Layout.astro`). It ships no JavaScript and
uses no UI framework. It deploys as a static-assets Cloudflare Worker (`wrangler.jsonc`, serving
`dist/`; Workers Builds runs `npm run build` then `npx wrangler deploy`). There are no tests and no lint.
`npm run build` (`astro check && astro build`) is the only automated check; `npm run format` runs
Prettier.

## Components

- `src/components/ui/` holds owned daisyUI components, shadcn-style: one `.astro` file per daisyUI
  component, edited here, never imported prebuilt. daisyUI component classes (`btn`, `card`, …)
  appear only in this folder. Icons are inline SVGs where they are used.
- Props extend `HTMLAttributes<'…'>` from `astro/types`. Rest attributes are spread and the caller's
  `class` is merged last with `class:list`. Variants are union-typed props mapped through a
  `Record<Variant, string>` of complete class strings: never build a class name from a string. A
  component that renders a heading takes the level as a prop (`titleAs`). Theme tokens only, no hex
  colours: the palette is the daisyUI theme plus the extra `@theme` colours in `global.css`
  (`line`, `ink`, `muted`, `subtle`, …). Build only the variants the page uses.
- Site-specific pieces (`SiteNav`, `Hero`, `SkillCard`, `ProjectTile`) live in `src/components/` and
  compose `ui/`.
  Page content stays inline in `src/pages/index.astro`.

## Gotchas

- `package-lock.json` is gitignored on purpose (npm/cli#4828: a lockfile written on one OS misses
  another's native bindings). Revisit it in the Cloudflare task.
- Node >=22.23.4 (`engines` in `package.json`; Astro 7.4 needs it). TypeScript stays on ^6 because
  `@astrojs/check` does not support 7.
- Astro 7 compiles templates with JSX whitespace rules (`compressHTML: 'jsx'`): a line break
  between text and an inline tag (`<strong>`, `<a>`) drops the space. Keep the word and the tag
  on one line.
- `.vscode/` is gitignored.
- The design has one breakpoint, `max-width: 900px` inclusive: use the `narrow:` variant from
  `global.css`, not Tailwind's `md:`/`max-*` (they differ at the edge).
- No JavaScript, so two pieces run on CSS alone. The menu drawer (`ui/Drawer.astro`) opens on
  `:target` (`#mobile-menu`), not daisyUI's checkbox: a checkbox cannot be closed by a link. The
  skill filter is hidden radios plus `:has()` selectors generated in the frontmatter of
  `index.astro` (the `filtering:` variant is on while a skill is picked). Keep both script-free.

## Working agreements

- **Approval means commit.** When the developer approves a stop (`/next`, "approved", "go"), commit
  each subtask's files, staged by name (never `git add -A`), under its title in Conventional Commits
  format (`feat: …`, `fix: …`, `chore: …`). Never amend or force-push.
- **No apostrophes anywhere in a commit message** (title or body): write "do not", "the site logo".
  The commit guard refuses them.
- **Never add Claude as a co-author.** No `Co-Authored-By: Claude …` line (or any other AI
  co-author trailer) in a commit message, whatever the tool's default attribution says.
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
