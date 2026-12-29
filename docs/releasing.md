# Releasing

1. Raise `version` in `app/pubspec.yaml` and `appVersion` in `app/lib/core/text.dart`. The number after `+` must grow with every release.
2. Add `docs/releases/<version>.md` with the release notes.
3. Do the manual checks below, then merge to `main`.

The [release workflow](../.github/workflows/release.yml) does the rest. It runs the tests, builds and signs the arm64 and universal APKs, uploads them to a draft, downloads them again, compares checksums and signer, and publishes. A version that already has a tag is not released again. In a pull request with a new version, the same workflow builds the APKs without publishing them.

If a run fails, merge a fix. A change to the app, the packages or the notes starts it again by itself, because `main` then still holds a version without a release. For any other cause, choose "Run workflow" on `main` in the Actions tab. Versions that start with `0.` were marked as pre-releases. From 1.0.0 on, each version is a normal release, and GitHub shows it as the latest one.

## What runs when

`.github/changes.sh` decides from the changed files. A file that it does not know needs everything.

| Changed | Builder and picture checks | App and package tests | Android build |
| - | - | - | - |
| The app, its packages, prompts, `pubspec` files, CI itself | yes | yes | yes |
| Only tests | yes | yes | no |
| `pictures/` | yes | yes | no |
| `tools/` | yes | no, except for the text cases that the tests share | no |
| `docs/`, `README.md` and other texts at the top | no | no | no |
| `release.yml` | no | no | no, but the release workflow tries itself out |
| `site/`, `site.yml` | no | no | no, but the website is built and checked |

A release, and a run started by hand, always check everything. The signed APKs are built only for a version that has no release yet, and when the release workflow itself changes. To try the rules: `echo docs/releasing.md | .github/changes.sh -`

On `main` every run ends, even when the next one has started: the next one may be only about documents, and would then test no code.

## The website

`.github/workflows/site.yml` builds [the website](https://calolens.github.io) from `site/`. It runs when `site/`, the food table or the list of pictures changes on `main`, and after every release, so that the download button always leads to the newest APK. While `main` holds a version that is not released yet, the website waits: the new texts, pictures and the new download go online together after the release. When the release fails, the website stays as it is. Started by hand under Actions, it publishes in any case. A pull request builds and checks the pages but publishes nothing.

GitHub gives the address without a folder only to a repository named `calolens.github.io`. The workflow puts the finished pages there, as one commit that replaces the last one. So change the website here, never there.

It needs this set-up once:

1. `Calolens/calolens.github.io` exists and is public. Its Pages settings publish the branch `main` from the folder `/ (root)`.
2. It has a deploy key with write access: `ssh-keygen -t ed25519 -N '' -f site_key`, then `site_key.pub` under Settings, Deploy keys.
3. This repository has the secret `SITE_KEY` with the content of `site_key`, under Settings, Secrets and variables, Actions.

## What the builds keep

Compiling the C++ code of the plugins, shrinking the Java code and downloading packages take most of a build and rarely change. CI keeps the results, and `.github/actions/setup` brings them back.

- **Who saves:** only the CI jobs, which never see the signing key. The release workflow only reads. GitHub keeps what a pull request saves away from `main`.
- **When it is new:** when `pubspec.lock`, the root `pubspec.yaml`, anything in `app/android` or the setup itself changes. The next CI build then starts from nothing, builds for all processors and saves the result. A release build that runs before that uses the newest older one, and Gradle rebuilds what no longer fits.
- **What is in it:** downloads, the compiled C++ code of the plugins, and Gradle's build cache, which also holds the app's Java and Kotlin code and packed assets. Gradle uses an entry only when everything it was made from is the same.
- **What is never in it:** the compiled Dart code, the APKs, the build folders and the signing key.
- **To start clean:** delete the entries under Actions, Caches, then choose "Run workflow" for CI on `main`.

## Build a signed APK by hand

Put the signing details in `app/android/key.properties`, which Git ignores:

```properties
storeFile=/absolute/path/to/release.jks
storePassword=...
keyAlias=calolens
keyPassword=...
```

Without this file, a release build is signed with the debug key and must not be published. Build from `app/`:

```sh
flutter build apk --release --split-per-abi -P force-version-code-ignoring-abi=true
flutter build apk --release
```

The extra property keeps one version code, so the universal APK can replace the arm64 one. Do not use `--target-platform` for the small APK: it leaves plugin libraries for other processors in the file, and phones that cannot run the app would accept it.

## Signing key

Android installs an update only when it is signed with the same key. Every version from v0.2.1 on uses one permanent key. The workflow knows the SHA-256 of its certificate and publishes nothing when the key is missing or different.

The key is not in this repository. Its owner keeps two files, best in two safe places:

- `calolens-release.jks`: the key itself, with the alias `calolens`
- `calolens-signing.env`: the same key and its password, as the four secrets the workflow needs

**Nobody can recreate a lost key.** Users would have to uninstall the app before the next update. Anyone who has these files can sign an app that phones accept as an update to CaloLens, so do not share them.

To add the secrets, or to add them again, run this in the folder with the file:

```sh
gh secret set --env-file calolens-signing.env --repo Calolens/calolens
```

You can also add them by hand under Settings, Secrets and variables, Actions: `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS` and `ANDROID_KEY_PASSWORD`. Pull requests build without them, using a temporary key.

v0.1.0 and v0.2.0 were signed with temporary keys that were not kept. Moving from them needs a backup, an uninstall and a restore, once. API keys are not part of the backup and must be entered again.

## Manual checks

- Fresh install, "Continue offline", search, log a meal, restart: the meal is still there.
- Text, photo and voice with a real key, then the same without internet.
- Aeroplane mode: search and Quick match still work.
- Scan: a product by its barcode, the same product again without internet, an unknown code and then its nutrition table, a table in aeroplane mode, and a table from the gallery.
- Backup, uninstall, install, restore.
- On a real phone: camera, microphone, read aloud, large text and TalkBack.

## App stores

The app is AGPL-3.0. Some app stores add terms that may conflict with it. Before a release on the App Store, ask a lawyer whether a licence exception from all contributors is needed.
