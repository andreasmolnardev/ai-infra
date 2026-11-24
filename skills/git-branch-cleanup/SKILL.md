---
name: git-branch-cleanup
description: Audits outstanding local and remote Git branches against the repository's actual default branch, detecting squash-merged and cherry-picked changes. Strictly read-only until user approval.
---

# Git Branch Cleanup

Safely audit stale, merged, squash-merged, and unmerged branches and propose a cleanup or integration plan.

## Safety Rule

**Remain strictly read-only until explicit user approval.** Never delete branches, force-push, rebase, or merge during the audit phase.

## Audit Procedure

1. **Detect the actual default branch**
   - Determine the repo's real default branch (e.g., `git symbolic-ref refs/remotes/origin/HEAD` or checking `main`/`master`), not an assumed name.
   - Fetch latest remote refs (`git fetch --prune` only if appropriate; otherwise note if refs may be stale).
2. **Classify every branch**
   - **Merged**: Reachable from the default branch (`git branch --merged`).
   - **Squash-merged or cherry-picked**: Check commit patch-ids / tree diffs (`git cherry`, `git merge-tree`, or diffing against default branch) so squash-merged PRs are not misclassified as unmerged.
   - **Active / unmerged**: Has genuine unintegrated commits; summarize commit count, last commit date, and high-level diff.
   - **Gone upstream**: Local branch whose remote tracking branch was deleted.
3. **Present a cleanup plan**
   - Group branches into: *Safe to delete*, *Needs review / possible squash-merge*, and *Keep / integrate*.
   - For branches with unintegrated work, propose a safe integration strategy (merge, rebase, or cherry-pick).
4. **Execute only after approval**
   - Run the approved deletions or integrations and report the final branch list.
