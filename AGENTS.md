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

- **Heavy files that can be rebuilt go on Dev by default** (owner, December 31 2026): DerivedData (`-derivedDataPath`), Swift builds (`--scratch-path`), result bundles, extra worktrees made only for builds, screen recordings once made, packaging work and large downloads. Work in a folder of your own, such as `/Volumes/Dev/adam.boscarino.me-<task>`, and delete it when the task is done.
- Keep repos, saves, databases, secrets, original artwork, signed archives of shipped builds and simulators on the internal disk. Dev is not backed up, so never keep the only copy of anything there.
- Build an app you will run in a simulator with DerivedData on the internal disk: a Debug app launched from Dev can hang before its first frame. `simctl io screenshot` also hangs when it writes to Dev, so save captures to the internal disk and move them after.
- `/Volumes/Dev/Archives/<repo>` holds older Xcode archives, some linked from the repo's `build/`. `/Volumes/Dev/DerivedData` holds idle build data moved out of Xcode's folder. Leave folders other sessions made alone.
- Check that it is mounted first (`mount | grep -q ' /Volumes/Dev '`) and use the internal disk if it is not. Never create `/Volumes/Dev` yourself.
- Check both disks before heavy work. Aim for 40 GB free on the internal disk and 100 GB on Dev. Below 20 GB internal, pause what writes to the internal disk (simulators, app and UI tests, captures, archives); builds that write to Dev can go on. Below 10 GB internal, pause all heavy jobs.
- Deleting files may free nothing at first, because Time Machine's local snapshots can still hold them. macOS drops those after about a day. Ask the owner before deleting any.

## Year in Review

`data/years.yaml` drives the ledger, recaps, home page numbers and one shareable page per year
(`/year-in-review/2026/`, made by `content/year-in-review/_content.gotmpl`). After changing a year's
`intro` or `stats`, run `make cards` and commit the images in `static/images/year-in-review/`; CI does not draw them.
