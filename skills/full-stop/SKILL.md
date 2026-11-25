---
name: full-stop
description: Takes a change end-to-end—implement, prove, self-review, commit, push, open PR, and babysit CI—then stops when the PR is ready for the user to merge.
---

# Full Stop

Default "complete this goal" delivery mode. Takes work all the way to a green, merge-ready PR without merging or deploying.

## Procedure

1. **Implement & self-audit**
   - Finish all planned phases (do not stop at a scaffold or partial slice).
   - Run a `git status` and `git diff` self-audit to ensure no stray diffs, scratch files, or unrelated edits are included.
2. **Prove it** (`skills/implementation-verification`)
   - Run typecheck, lint, tests, and build.
   - Verify real runtime behavior (and explicitly note anything unverified, such as unavailable UI preview).
   - For non-trivial or multi-client parity work, run a read-only adversarial self-review against the original request and diff.
3. **Commit, push & open PR**
   - Commit cleanly on a feature branch, push, and open (or update) the PR with a clear summary and verification notes.
4. **Babysit until ready**
   - Watch CI checks and review feedback; fix any failing checks or small review comments.
5. **Stop & hand off** (`skills/implementation-handoff`)
   - Stop once the PR is green and ready for the user to merge.
   - Never merge or deploy in `full-stop` mode.
