---
name: repo-cleanup
description: Audits a repository holistically—surfacing branches ahead of the default branch (including squash-merged/cherry-picked), open PRs, open issues, and stale worktrees. Strictly read-only until user approval.
---

# Repo Cleanup

Holistic repository hygiene audit. **Remain strictly read-only until explicit user approval.**

## Audit Procedure

1. **Detect actual default branch**
   - Determine the repo's real default branch (e.g., `git symbolic-ref refs/remotes/origin/HEAD`), not an assumed name.
2. **Audit branches**
   - Classify all local and remote branches against the default branch:
     - **Merged**: Reachable from default branch.
     - **Squash-merged or cherry-picked**: Check patch-ids / tree diffs (`git cherry`, `git merge-tree`, or diff vs default) so squash-merged PRs are not misclassified as unmerged.
     - **Ahead of main / unmerged**: Summarize commit count, last commit date, and high-level purpose.
     - **Gone upstream**: Local branches whose remote tracking branch was deleted.
3. **Audit open PRs & open issues**
   - List open PRs with status (draft, failing CI, ready to merge, stale, conflicts).
   - List open issues (highlighting stale, duplicate, or already-resolved issues). Always read **issue bodies and comments**—not just titles or labels—when auditing open issues against the repository's default branch and codebase.
4. **Audit stale worktrees & plans**
   - Surface leftover Git worktrees and any completed plans still sitting in `plans/active/` that should move to `plans/archive/`.
5. **Present cleanup plan**
   - Group findings into: *Safe to delete/archive*, *Needs review / possible squash-merge*, and *Keep / integrate* (with proposed merge/rebase/cherry-pick strategy).
6. **Execute only after approval**
   - Apply only the user-approved actions and report the final state.
