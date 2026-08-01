# Git Workflow

## Branching

- `main` is protected in practice: never commit to it directly.
- Every phase in [PROJECT_ROADMAP.md](../../PROJECT_ROADMAP.md) is one branch: `chore/<name>` for setup/tooling, `feature/<name>` for user-facing functionality.

```bash
git checkout main
git pull
git checkout -b feature/catalog-models
```

## Commits

- Small, focused commits — one logical change each.
- Imperative mood summary line (e.g. "Add catalog module entity", not "Added" or "Adding").
- Body explains *why* when it's not obvious from the diff alone.

```bash
git add lib/features/catalog/domain/entities/module.dart
git commit -m "Add Module entity for catalog domain layer"
```

## Keeping a branch current

```bash
git fetch origin
git rebase origin/main
```

## Opening a PR

```bash
git push -u origin feature/catalog-models
gh pr create --title "Add catalogue domain models" --body-file pr-description.md
```

Use the PR description format from [CONTRIBUTING.md](../../CONTRIBUTING.md).

## After merge

```bash
git checkout main
git pull
git branch -d feature/catalog-models
```

## Initial repo setup (done once, Phase 0)

`main` needs at least one commit before a PR can target it, so the bootstrap step is the one accepted exception to "never commit to main directly": a minimal commit (license + gitignore only, no app code). Everything else — the actual Flutter scaffold, app shell, and documentation — goes through `chore/project-setup` and a real PR, like every phase after it.

```bash
cd ms_learn_companion
git init -b main
git add LICENSE .gitignore
git commit -m "chore: initialize repository"

gh repo create ms_learn_companion --public --source=. --remote=origin
git push -u origin main

git checkout -b chore/project-setup
git add -A
git commit -m "chore: scaffold Flutter project and documentation foundation"
git push -u origin chore/project-setup
gh pr create --title "Phase 0: project setup" --body-file pr-description.md
```
