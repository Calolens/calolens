# Releasing

1. Raise `version` in `app/pubspec.yaml` and `appVersion` in `app/lib/core/text.dart`. The number after `+` must grow with every release.
2. Add `docs/releases/<version>.md` with the release notes.
3. Do the manual checks below, then merge to `main`.

The [release workflow](../.github/workflows/release.yml) does the rest. It runs the tests, builds and signs the arm64 and universal APKs, uploads them to a draft, downloads them again, compares checksums and signer, and publishes. A version that already has a tag is not released again. In the pull request, the same workflow builds the APKs without publishing them.

If a run fails, fix the cause and choose "Run workflow" on `main` in the Actions tab. Versions that start with `0.` are marked as pre-releases.

## What the builds keep

Compiling the C++ code of the plugins, shrinking the Java code and downloading packages take most of a build and rarely change. CI keeps the results, and `.github/actions/setup` brings them back.

- **Who saves:** only the CI jobs, which never see the signing key. The release workflow only reads. GitHub keeps what a pull request saves away from `main`.
- **When it is new:** when `pubspec.lock`, the root `pubspec.yaml`, anything in `app/android` or the setup itself changes. The next build then takes longer once.
- **What is never kept:** the app's own compiled code and the build folders. They can hold signed files, and `app/android` holds the key while a release is built.
- **To start clean:** delete the entries under Actions, Caches and run CI on `main`.

A pull request that changes the version or the release notes is built by the release workflow, so the `android` check of CI only says so and ends. Look at the release check before you merge.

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
- Barcode: a product, the same product again without internet, and an unknown code.
- Backup, uninstall, install, restore.
- On a real phone: camera, microphone, read aloud, large text and TalkBack.

## App stores

The app is AGPL-3.0. Some app stores add terms that may conflict with it. Before a release on the App Store, ask a lawyer whether a licence exception from all contributors is needed.
