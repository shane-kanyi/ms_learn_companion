# Contributing

This is currently a solo learning/portfolio project, but the workflow below is followed as if it were a real team project.

## Branching

- Never commit directly to `main`.
- Branch names follow `type/short-description`:
  - `chore/…` — tooling, setup, non-feature maintenance (e.g. `chore/project-setup`)
  - `feature/…` — new functionality (e.g. `feature/catalog-browser-ui`)
- One phase (see [PROJECT_ROADMAP.md](PROJECT_ROADMAP.md)) = one branch = one PR.

## Commits

- Small, focused commits.
- Message format: short imperative summary line, blank line, then context if needed (why, not just what).

## Before opening a PR — branch completion checklist

A phase/branch is not done until all of the following are true:

- [ ] Feature complete for the phase's stated goal
- [ ] Tested (`flutter analyze` and `flutter test` pass; manual run/screenshot for UI changes)
- [ ] `README.md` updated (status, features, setup if changed)
- [ ] `CHANGELOG.md` updated (`[Unreleased]` section)
- [ ] `PROJECT_ROADMAP.md` updated (move phase from Upcoming → Completed, update Active)
- [ ] `DECISIONS.md` updated if a significant architectural choice was made
- [ ] `docs/features/*.md` created/updated if a user-facing feature shipped
- [ ] `docs/learning-journal.md` updated with what was built/learned
- [ ] Commit messages reviewed for clarity
- [ ] PR description drafted (see format below)

## PR description format

```markdown
## Summary

## Changes Made

## Testing

## Documentation Updated

## Known Limitations

## Next Steps
```

## Code style

- `dart format .` before committing.
- `flutter analyze` must report no issues.
- Follow the feature-first structure under `lib/features/<feature>/{data,domain,presentation}` — see [docs/architecture/system-overview.md](docs/architecture/system-overview.md).
