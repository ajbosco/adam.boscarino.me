# Agent notes

## Cleaning up

Claude and Codex clean up after themselves. Once work is merged and deployed (or abandoned), remove its git worktrees (`git worktree remove`, then `git worktree prune`), delete scratch build folders (extra DerivedData paths, scratch `.build` folders, screenshot dumps), keep only the newest `.xcarchive` per app, and delete any simulators created for the task. Stop anything you started in the background. Never remove something another running session is still using, and save uncommitted changes as a patch before removing a worktree that has them.

## Keeping project context current

Agents should update `AGENTS.md` in the same change whenever their work reveals or changes
context that future sessions need: project conventions, architecture, important paths,
development commands, validation steps, or durable user preferences. Keep entries concise
and grounded in verified project behavior. Revise or remove stale guidance, and link to
existing documentation for details instead of duplicating it. Do not record secrets,
temporary task progress, or unverified assumptions.
