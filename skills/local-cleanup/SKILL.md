---
name: local-cleanup
description: Performs targeted post-task cleanup after an agent finishes working on a specific change—auditing git status/diff, discarding stray edits, removing scratch files, and tidying temporary worktrees or branches.
---

# Local Cleanup

Use after an agent has worked on a specific task or feature to leave the working tree and local branch spotless.

## Procedure

1. **Audit working tree & diff**
   - Run `git status` and `git diff` to inspect every modified, staged, and untracked file.
   - Verify every changed line belongs to the current task.
2. **Remove stray artifacts**
   - Delete temporary scratch files, debug logs, or generated artifacts not meant to be committed.
   - Discard unrelated edits made by mistake—**never** revert pre-existing dirty files that belonged to the user before the task started.
3. **Tidy task-scoped Git state**
   - Ensure commits are clean and scoped to the task.
   - Remove any temporary local worktrees or scratch branches created solely for this task (only after verifying their work is committed/merged or explicitly discarded).
4. **Report**
   - Confirm final `git status` is clean (or list any pre-existing user changes left untouched).
