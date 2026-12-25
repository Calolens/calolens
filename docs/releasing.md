# Releasing

1. Raise `version` in `app/pubspec.yaml` and `appVersion` in `app/lib/core/text.dart`. The number after `+` must grow with every release.
2. Add `docs/releases/<version>.md` with the release notes.
3. Do the manual checks below, then merge to `main`.

The [release workflow](../.github/workflows/release.yml) does the rest. It runs the tests, builds and signs the arm64 and universal APKs, uploads them to a draft, downloads them again, compares checksums and signer, and publishes. A version that already has a tag is not released again. In the pull request, the same workflow builds the APKs without publishing them.

If a run fails, fix the cause and choose "Run workflow" on `main` in the Actions tab. Versions that start with `0.` and versions with a temporary key are marked as pre-releases.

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

Android installs an update only when it is signed with the same key. **v0.1.0 and v0.2.0 are signed with temporary keys that were not kept.** Each update from them needs an uninstall. Before that, users should save an encrypted backup in Settings and restore it afterwards. API keys are not part of the backup and must be entered again.

Create the permanent key once, keep it outside the repository, and store two copies safely:

```sh
keytool -genkeypair -v -keystore release.jks -alias calolens \
  -keyalg RSA -keysize 4096 -validity 10000
```

Then add four repository secrets under Settings, Secrets and variables, Actions: `ANDROID_KEYSTORE_BASE64` (the output of `base64 -w0 release.jks`), `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS` and `ANDROID_KEY_PASSWORD`. Without them, the workflow signs each version with a new temporary key and says so in the release notes.

## Manual checks

- Fresh install, "Continue offline", search, log a meal, restart: the meal is still there.
- Text, photo and voice with a real key, then the same without internet.
- Aeroplane mode: search and Quick match still work.
- Barcode: a product, the same product again without internet, and an unknown code.
- Backup, uninstall, install, restore.
- On a real phone: camera, microphone, read aloud, large text and TalkBack.

## App stores

The app is AGPL-3.0. Some app stores add terms that may conflict with it. Before a release on the App Store, ask a lawyer whether a licence exception from all contributors is needed.
