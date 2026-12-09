# Workflow Configuration

## Project
- **Language:** TypeScript (+ `.astro` components)
- **Framework:** Astro 4 (`output: "server"`, Netlify adapter) with React 18 islands, Tailwind CSS 3 + daisyUI 4
- **Monorepo:** No
- **Package manager:** npm

## Commands
- **Test:** none (no test runner; proofs are behavioural, see `writing-plans` → Proof)
- **Lint:** none
- **Format:** none
- **Format check:** none
- **Build:** npm run build (`astro check && astro build`: typecheck + build)
- **Run:** npm run dev (http://localhost:4321)

## Ticket Tracker
- **System:** None

## Git
- **Hosting:** GitHub (healyjames/jameshealy.co.ukv2)
- **Default branch:** main
- **Branch convention:** `<type>/<kebab-summary>`, type one of feat, fix, chore, refactor, docs, spike
- **Commit messages:** Conventional Commits (`feat: …`, `fix: …`, `chore: …`)

## Workflow
- **Work page:** simple

## Sign-off
- **Default checks:** code-review, performance, security, seo, docs, acceptance

## Environments
- **PR environment:** none (no Netlify deploy previews)
- **Dev:** none (local only: `npm run dev`)
- **Production:** jameshealy.co.uk, deployed by Netlify on merge to `main`
- **Deployed version:** the Netlify dashboard's latest production deploy (commit SHA)

## Clean-up
- **Releases:** no
- **Cadence:** after each PR merges (merged to `main` = live)
- **Release check:** n/a
- **Worktree folder:** .claude/worktrees
- **Kept checkouts:** none
- **Build output:** dist/, .astro/, .netlify/
- **Per-checkout indexes:** none
- **Never touch:** user/, ledger/

## House style
- **Stylesheet:** .claude/skills/presentation/house-style.css (forge neutral)

## Working Directories
- **Work folder:** .claude/temp/work/<slug>/ (research.md, plan.md, status.md for one piece of work)
- **Proof folder:** <work folder>/proof/ (proof scripts, captured output, screenshots; not committed)
- **Tier ledger:** .claude/temp/ledger/tier-overrides.tsv
- **Worktrees:** .claude/worktrees/<name>/ (the `worktree` skill; gitignored)
- **Records:** .claude/temp/complete/<slug>.md (one per finished piece of work, written by `/clean-up`)
- **Clean-up ledger:** .claude/temp/ledger/clean-up.tsv
- **AI temp files:** .claude/temp/
- **AI docs:** .claude/docs/

## Guardrails
- **commit-guard:** installed (`.claude/hooks/commit-guard.sh`)
- **push-script:** installed (`.claude/scripts/push-branch.sh`)
- **settings-hardening:** installed (`.claude/settings.json`)

## Modules
- **observability:** skipped
- **audit:** skipped
- **release:** skipped
- **secrets:** skipped

## Project conventions
- architecture / testing / coding docs: deferred (re-run `/install` or `/clarify <topic>` to add)

## Forge Workflow
- **Version:** 2.0.0
