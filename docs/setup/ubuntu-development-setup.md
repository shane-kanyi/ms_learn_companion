# Ubuntu Development Setup

System-level tooling required to work on MS Learn Companion, and how it was installed on this machine (Ubuntu 24.04). Update this file whenever setup steps change.

## Base tools

```bash
sudo apt update
sudo apt install -y git curl unzip
```

## Flutter & Dart

Flutter is installed via the official git-based install (not snap, to avoid confinement issues with the Android SDK/emulator):

```bash
git clone https://github.com/flutter/flutter.git -b stable ~/development/flutter
echo 'export PATH="$PATH:$HOME/development/flutter/bin"' >> ~/.bashrc
source ~/.bashrc
flutter doctor
```

Dart ships bundled with Flutter — no separate install needed.

## Android toolchain

Android Studio's full IDE is not required; only the SDK + command-line tools + an emulator image are needed.

If you already have `~/Android/Sdk` with `platform-tools`/`platforms`/`build-tools` (e.g. from a previous Android Studio install) but no `cmdline-tools`, add just the command-line tools:

```bash
mkdir -p ~/Android/Sdk/cmdline-tools
curl -sL https://dl.google.com/android/repository/commandlinetools-linux-14742923_latest.zip -o /tmp/cmdline-tools.zip
unzip -q /tmp/cmdline-tools.zip -d ~/Android/Sdk/cmdline-tools
mv ~/Android/Sdk/cmdline-tools/cmdline-tools ~/Android/Sdk/cmdline-tools/latest
rm -f /tmp/cmdline-tools.zip

cat >> ~/.bashrc << 'EOF'
export ANDROID_HOME="$HOME/Android/Sdk"
export PATH="$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator"
EOF
source ~/.bashrc

yes | sdkmanager --licenses
```

Check for an existing emulator, or create one:

```bash
avdmanager list avd
# if none exists:
sdkmanager "system-images;android-36;google_apis_playstore;x86_64"
avdmanager create avd -n Pixel_API_36 -k "system-images;android-36;google_apis_playstore;x86_64" -d pixel
```

Run it with `flutter emulators --launch <emulator-id>` or via Android Studio's Device Manager / VS Code's Flutter device picker.

### JDK gotcha: JRE is not enough

`flutter doctor` only checks that a `java` binary exists on `PATH` — it does **not** verify a full JDK (with `javac`) is installed. If your system only has `openjdk-21-jre` (no `-jdk` package), `flutter doctor` reports Android toolchain as green, but `flutter build apk` / `flutter run` on Android fails deep in a Gradle stack trace:

```text
Failed to calculate the value of task ':app:compileDebugJavaWithJavac' property 'javaCompiler'.
   > Toolchain installation '/usr/lib/jvm/java-21-openjdk-amd64' does not provide the required capabilities: [JAVA_COMPILER]
```

Fix: `sudo apt install openjdk-21-jdk` (not just `-jre`).

If that error persists after installing the JDK, the real cause may be a **corrupted Gradle journal cache** (Gradle caches toolchain-capability detection, and a corrupted cache entry produces the exact same "does not provide JAVA_COMPILER" message even with a valid JDK). Clear it and retry:

```bash
cd android && ./gradlew --stop && cd ..
rm -rf ~/.gradle/caches/journal-1
flutter build apk --debug
```

This does **not** delete downloaded dependencies (`~/.gradle/caches/modules-2/`), so the retry doesn't need to re-download anything — only Gradle's own bookkeeping journal is rebuilt.

## Chrome (web target)

Chrome must be installed for `flutter run -d chrome`. On Ubuntu, install `google-chrome-stable` from Google's apt repo, or use Chromium as a fallback (`sudo apt install chromium-browser`) and set `CHROME_EXECUTABLE` if the binary name differs.

## VS Code extensions

```bash
code --install-extension Dart-Code.dart-code
code --install-extension Dart-Code.flutter
code --install-extension redhat.vscode-yaml
code --install-extension mikestead.dotenv
code --install-extension usernamehw.errorlens
code --install-extension editorconfig.editorconfig
code --install-extension davidanson.vscode-markdownlint
```

## Supabase CLI

No official apt/snap package; installed as a standalone binary into `~/.local/bin` (already on `PATH` via `~/.profile` on most Ubuntu installs):

```bash
SUPA_VERSION="2.31.8"   # check https://github.com/supabase/cli/releases for latest
curl -sL "https://github.com/supabase/cli/releases/download/v${SUPA_VERSION}/supabase_linux_amd64.tar.gz" -o /tmp/supabase.tar.gz
tar -xzf /tmp/supabase.tar.gz -C /tmp
mv /tmp/supabase ~/.local/bin/supabase
chmod +x ~/.local/bin/supabase
rm -f /tmp/supabase.tar.gz
supabase --version
```

## Node.js

Used for tooling only (not app runtime). If not already installed, use [nvm](https://github.com/nvm-sh/nvm) rather than apt's outdated version:

```bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
nvm install --lts
```

## Deno

Supabase Edge Functions run on Deno. A local Deno install is useful for writing/testing functions directly (outside `supabase functions serve`):

```bash
curl -fsSL https://deno.land/install.sh | sh
cat >> ~/.bashrc << 'EOF'
export DENO_INSTALL="$HOME/.deno"
export PATH="$DENO_INSTALL/bin:$PATH"
EOF
source ~/.bashrc
deno --version
```

## GitHub CLI (`gh`)

```bash
GH_VERSION="2.75.1"   # check https://github.com/cli/cli/releases for latest
curl -sL "https://github.com/cli/cli/releases/download/v${GH_VERSION}/gh_${GH_VERSION}_linux_amd64.tar.gz" -o /tmp/gh.tar.gz
tar -xzf /tmp/gh.tar.gz -C /tmp
cp "/tmp/gh_${GH_VERSION}_linux_amd64/bin/gh" ~/.local/bin/gh
chmod +x ~/.local/bin/gh
rm -rf /tmp/gh.tar.gz "/tmp/gh_${GH_VERSION}_linux_amd64"

gh auth login   # interactive: choose GitHub.com -> HTTPS -> Login with a web browser
```

## Verifying everything

```bash
flutter doctor -v
gh auth status
supabase --version
deno --version
```
