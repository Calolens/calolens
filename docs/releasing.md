# Releasing

1. Raise `version` in `app/pubspec.yaml`. The number after `+` must grow with every release.
2. Run the checks from [CONTRIBUTING](../CONTRIBUTING.md) and the manual checks below.
3. Put the signing details in `app/android/key.properties`, which Git ignores:

   ```properties
   storeFile=/absolute/path/to/release.jks
   storePassword=...
   keyAlias=calolens
   keyPassword=...
   ```

   Without this file, a release build is signed with the debug key and must not be published.
4. Build from `app/`:

   ```sh
   flutter build apk --release --target-platform android-arm64
   flutter build apk --release
   ```

   Copy the first file before the second build replaces it. Do not use `--split-per-abi`: it changes the version code, and then the universal APK cannot replace the arm64 one.

5. Check the signer with `apksigner verify --print-certs`, then publish the APKs and their SHA-256 checksums in a GitHub Release.

## Signing key

Android installs an update only when it is signed with the same key. **v0.1.0 is signed with a temporary key that was not kept.** The first release with a permanent key needs an uninstall. Before that, users should save an encrypted backup in Settings and restore it afterwards. API keys are not part of the backup and must be entered again.

Create the permanent key once, keep it outside the repository, and store two copies safely:

```sh
keytool -genkeypair -v -keystore release.jks -alias calolens \
  -keyalg RSA -keysize 4096 -validity 10000
```

## Manual checks

- Fresh install, "Continue offline", search, log a meal, restart: the meal is still there.
- Text, photo and voice with a real key, then the same without internet.
- Aeroplane mode: search and Quick match still work.
- Barcode: a product, the same product again without internet, and an unknown code.
- Backup, uninstall, install, restore.
- On a real phone: camera, microphone, read aloud, large text and TalkBack.

## App stores

The app is AGPL-3.0. Some app stores add terms that may conflict with it. Before a release on the App Store, ask a lawyer whether a licence exception from all contributors is needed.
