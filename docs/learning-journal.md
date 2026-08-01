# Learning Journal

A running, beginner-friendly log of what was built and learned, phase by phase. Written for future-me as much as anyone else.

---

## Phase 0 — Project Setup (`chore/project-setup`)

**What was built**

- A fresh Flutter project (`ms_learn_companion`) targeting Android, Web, iOS, and Linux desktop.
- The app "shell": `main.dart` → `ProviderScope` (Riverpod) → `MsLearnCompanionApp` (`MaterialApp.router`) → `GoRouter` → a placeholder home screen.
- A feature-first `lib/` folder structure (`core/`, `features/<name>/{data,domain,presentation}`, `shared/`) with empty folders ready for future phases.
- A full documentation set: README, CHANGELOG, roadmap, ADRs, contributing guide, this journal, and setup guides under `docs/setup/`.
- Local dev environment: Android SDK command-line tools + an emulator, Supabase CLI, Deno, GitHub CLI (`gh`), and Flutter/Dart VS Code extensions.

**What I learned**

- `flutter create` scaffolds a *lot* more than just `lib/main.dart` — Android/iOS/Linux platform folders, a `.metadata` file tracking the Flutter version used, and a generated `.gitignore`.
- Riverpod's `ProviderScope` has to wrap the app at the very top (in `main()`), before `MaterialApp` — it's what makes `ref.watch(...)` work anywhere below it in the widget tree.
- `MaterialApp.router(...)` (not the plain `MaterialApp(...)` with a `home:` property) is what you use when routing is handled by GoRouter — it takes a `routerConfig` instead of a `home` widget.
- Dart's `bool.fromEnvironment` / `String.fromEnvironment` read values passed at *build/run time* via `--dart-define`, not from a `.env` file at runtime — that's the mechanism behind the mock-mode toggle.
- The Android SDK's command-line tools (`sdkmanager`, `avdmanager`) are a separate download from "having installed Flutter" — `flutter doctor` can show a fully green Flutter install while Android SDK licensing is still unresolved.
- Why the Microsoft Learn **Platform** API needs authenticated access (Entra ID) while the older Catalog API doesn't — richer data (Applied Skills, Units, exam metadata) comes at the cost of needing an auth proxy before any of it is reachable, which is *why* mock mode exists.

**Mistakes made / near-misses**

- Nearly ran `flutter create` from inside the target directory instead of its parent, which would have nested `ms_learn_companion/ms_learn_companion/` — checked the resulting directory listing immediately after to confirm it landed in the right place.
- `gh auth login` needs a real interactive terminal (it opens a browser-based device-code flow) — it can't be driven by an automated shell, so it has to be run by hand.
- `flutter build apk` failed twice with `does not provide the required capabilities: [JAVA_COMPILER]` even after installing `openjdk-21-jdk` — turned out to be a corrupted Gradle journal cache (`~/.gradle/caches/journal-1`) poisoning toolchain-capability detection, not a real JDK problem. `flutter doctor` never surfaced either issue since it only checks that `java` exists, not `javac`. See [docs/setup/ubuntu-development-setup.md](setup/ubuntu-development-setup.md#jdk-gotcha-jre-is-not-enough).

**Useful commands**

```bash
flutter doctor -v                     # full environment diagnostic
sdkmanager --licenses                 # accept Android SDK licenses
avdmanager list avd                   # list emulators
flutter emulators                     # list emulators, Flutter's view
flutter analyze                        # static analysis
flutter test                           # run tests
gh auth login                          # authenticate GitHub CLI (interactive)
gh repo create <name> --public --source=. --remote=origin --push
```

**Follow-up learning topics**

- Riverpod code-generation (`riverpod_generator`) vs. hand-written providers — worth evaluating before Phase 4/5 when there are many providers.
- Supabase Row Level Security policy design (needed before any real user data exists — Phase 1/6/7).
- Microsoft Entra ID app registration flow and OAuth2 client-credentials vs. on-behalf-of flow for the Platform API (Phase 2).
