# AGENTS.md

Keep this repo clean. Follow these rules in every session.

## Rules

- Make the smallest change that solves the task. No unrequested features.
- Don't commit scratch scripts, logs, binaries or temporary files.
- Don't commit local paths, usernames or secrets.
- Reuse existing functions instead of copying them.
- Delete dead code and outdated files in the same change that replaces them.
- Commit generated files only if the README uses them. After changing a generator, regenerate its files.
- State only what you verified. No "zero", "all" or speed claims without a test or a reproducible command.
- One topic per commit. Never move a published tag.
- Before saying "done", run `blood check`, `blood test` and `blood build`, then report anything that failed or was skipped.
