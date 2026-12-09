# The branches the workflow owns: the ones /begin, /branch and /audit-fix create. Sourced by
# .claude/hooks/commit-guard.sh and .claude/scripts/push-branch.sh, so both refuse the same branches.
# /install fills both from the branch convention in docs/workflow-config.md.
OWNED_BRANCH='^(feat|fix|chore|refactor|docs|spike)/[a-z0-9][a-z0-9-]*$'
OWNED_HINT='<type>/<summary>, where type is feat, fix, chore, refactor, docs or spike'
