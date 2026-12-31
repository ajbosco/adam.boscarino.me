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

## External drive

Since December 29 2026 the Mac mini has a 1 TB external SSD with two volumes: `/Volumes/Dev` for development files and `/Volumes/Time Machine` for backups only.

- Use Dev for heavy files that can be rebuilt: DerivedData (`-derivedDataPath`), Swift builds (`--scratch-path`), test results, screen recordings, packaging work and large downloads. Work in a folder of your own, such as `/Volumes/Dev/adam.boscarino.me-<task>`, and delete it when the task is done.
- Keep repos, saves, databases, secrets and original artwork on the internal disk. Dev is not backed up, so never keep the only copy of anything there.
- `/Volumes/Dev/Archives/<repo>` holds older Xcode archives, some linked from the repo's `build/`. `/Volumes/Dev/DerivedData` holds idle build data moved out of Xcode's folder. Leave folders other sessions made alone.
- Check that it is mounted first (`mount | grep -q ' /Volumes/Dev '`) and use the internal disk if it is not. Never create `/Volumes/Dev` yourself.
- Free space limits are about the internal disk. Check it even when building on Dev.

## Year in Review

`data/years.yaml` drives the ledger, recaps, home page numbers and one shareable page per year
(`/year-in-review/2026/`, made by `content/year-in-review/_content.gotmpl`). After changing a year's
`intro` or `stats`, run `make cards` and commit the images in `static/images/year-in-review/`; CI does not draw them.
