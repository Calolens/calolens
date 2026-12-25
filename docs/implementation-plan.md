# CaloLens v0.1.0: implementation plan

## Context

The repo `Calolens/calolens` is empty. The goal is a Flutter calorie tracker built from the system design doc: no project server, the user's own AI key (Sarvam first), nutrition numbers calculated from a food database, Indian dishes as a core feature. It ships as an Android APK on GitHub Releases. The code stays iOS-compatible, but iOS is not built or tested now. The Sarvam hackathon closes on 30 Dec, so the demo flow is built and tested before the wider features.

**Your decisions**

| Topic | Decision |
| - | - |
| Scope | Hackathon demo + Phase 1 (foundation) + Phase 2 (provider choice) |
| App ID / name | `app.calolens` / CaloLens |
| Signing | Throwaway key for v0.1.0 |
| UI language | English only, all text in ARB files. Voice, dish aliases and summaries support Indian languages |

**What I checked, and how it changes the design doc**

- Sarvam's SDK (0.1.52) documents the endpoints we need: `/v2/chat/completions` (`gemma4`, inline base64 images), `/v2/systemone` (`clef`, `sarvam-prism`), `/speech-to-text` (`saaras:v4`, 30 s limit, `keyterms`), `/text-to-speech` (`bulbul:v4-flash`). It says Clef works with any key; some docs pages still say otherwise. A live call will settle it.
- `sqlcipher_flutter_libs` is retired. Use `sqlite3` 3.x with its built-in `source: sqlite3mc` option, and check the cipher at startup so the app never silently runs unencrypted.
- `tflite_flutter` is discontinued. Use `flutter_litert` for Quick match.
- This machine has no KVM, so the Android emulator runs in slow software mode.

## In and out of v0.1.0

**In:** photo, voice and text logging; review screen; summary with optional read-aloud; Quick match; search; custom foods; favourites, recents and "same as yesterday"; barcode; goals with a safe minimum; diary and trends; hide-numbers mode; encrypted database; encrypted backup file; providers Sarvam, OpenAI, Anthropic and custom address; consent sheets; privacy dashboard with estimated cost.

**Out:** Gemini (its terms are unresolved in your doc), Local AI (2.6 GB model), health sync, reminders, app lock, iOS build, F-Droid and Play submission, IFCT/INDB data (no licence).

## Structure

As in section 13.3 of the doc, using a Dart pub workspace:

- `app/`: Flutter app. `lib/core/` (db, theme, router, l10n, secure storage), `lib/features/` (onboarding, diary, log_photo, log_voice_text, review, search, barcode, quick_match, ai_providers, goals, backup, settings)
- `packages/ai_core/`: pure Dart. Interfaces from section 6.1 (`MealNamer`, `DecisionModel`, `Summariser`, `Transcriber`), provider adapters, item schema validation
- `packages/food_core/`: pure Dart. Nutrition maths, ranges, matching and ranking, portion units, offline text parser, goal calculation
- `prompts/`, `tools/food_db_builder/` (Python), `tools/quick_match/` (dish vectors), `docs/`, `.github/workflows/`

Stack: Flutter 3.50.4, Riverpod, go_router, Drift with FTS5, dio, `flutter_secure_storage`, `image_picker`, `image`, `record`, `audioplayers`, `flutter_zxing`, `fl_chart`. Minimum Android version is 8.0 (API 26), raised only if a package needs it.

## Key design points

- **AI pipeline** (one path for photo, voice and text): prepare input, name items, match locally, decide, calculate in code, user confirms, save, summarise. The AI never supplies nutrients unless nothing matches, and then they are labelled "AI estimate".
- **Decisions:** Clef for photos, Prism for text and voice. Other providers answer the same questions as JSON, treated as weaker. If decisions fail, fixed rules apply and the user is asked.
- **Review screen:** least certain answers first. Below 0.8 the app asks. The oil/ghee choice always shows for dishes usually cooked in fat.
- **Privacy:** EXIF is removed by re-encoding. Keys live only in the Keystore and are never logged or backed up. Android auto-backup is off. No cleartext HTTP, so custom addresses need HTTPS. A failed call never moves to another provider by itself.
- **Quick match:** the 185 MB model is a checksummed, Wi-Fi-only download, not part of the APK. The user picks from five suggestions.
- **Food data:** USDA subset (CC0) plus about 60 of our own Indian recipes in YAML, with aliases and katori/piece weights. Open Food Facts results stay in a separate table (ODbL).

## Git and release

1. **`main`:** first commit with your design doc unchanged (`docs/system-design.md`), this plan (`docs/implementation-plan.md`), README, AGPL-3.0 licence and `.gitignore`. A PR needs a base to compare against.
2. **`claude/epic-shannon-m4nqdt`:** all app work, one commit and push per checkpoint, then a PR to `main`. I do not merge it.
3. **GitHub Release `v0.1.0`**, marked pre-release, from the tested PR commit: arm64 and universal APKs with SHA-256 checksums. If uploads are blocked here, a tag-triggered workflow builds and attaches them, and I re-test that APK.

## Checkpoints

| # | Work | Done when |
| - | - | - |
| 0 | Install Flutter and Android SDK, commit docs to `main`, scaffold, CI. **Try the emulator now**, before relying on it | Empty app builds and opens on the emulator |
| 1 | `food_core`, encrypted Drift database, migrations, food builder and recipes (against a small test fixture) | Unit tests pass; opening the database without the key fails |
| 2 | Design system, diary, search, custom foods, goals, trends, settings | A meal can be logged fully offline |
| 3 | `ai_core`, Sarvam adapter, key and consent screens, photo/voice/text flows, review, summary | All flows pass against a local mock server |
| 4 | OpenAI, Anthropic and custom adapters, barcode, backup, privacy dashboard | Adapter tests pass; backup restores on a clean install |
| 5 | **Network and key requests** (below), then the real USDA build, Quick match model and vectors, live Sarvam calls | Real data in the app; live contracts confirmed or gaps listed |
| 6 | Full emulator run, code and security review, fixes, README with screenshots and limits | Checklist below passes |
| 7 | PR to `main`, signed APK, GitHub Release | The downloaded release APK installs and runs |

If Quick match does not work, offline search takes its place, as your doc's cut line says.

## What I will need from you

- **At checkpoint 5, two approval cards.** Network access for `docs.sarvam.ai`, `huggingface.co` and its download host, `fdc.nal.usda.gov` and `world.openfoodfacts.org`. A secure form for a Sarvam key, which I never see. Without the key, Sarvam is tested only against the mock. Without USDA access, I cannot ship real nutrition data and will stop and ask, not invent values.
- **Repo visibility.** It is private, so only members can download the APK, and your doc says the hackathon needs a public repo. You would change this in GitHub settings.
- **Throwaway key effect.** A later version with your real key needs an uninstall first. The encrypted backup file carries the diary across.

## Verification

- **Automated:** `flutter analyze`; unit tests (maths, matching, parser, schema limits, each adapter's requests and errors); migration tests; widget tests for review and consent; Python tests for the food builder. All run in CI.
- **On the emulator, with the release APK**, driven by `adb` and `integration_test`, with screenshots I inspect:
  1. Fresh install, onboarding, "Continue offline", search, log a meal, restart, meal still there
  2. Text, photo and voice flows to a saved meal and summary, plus bad key, no network and malformed reply
  3. Airplane mode: search and Quick match still work
  4. Barcode decoding from an image, then lookup and cached lookup
  5. Backup, uninstall, reinstall, restore
  6. Database file unreadable without the key; no key in logs or backup; no GPS data in the uploaded photo
- **Fallback:** if the emulator is unusable here, run the same tests on a GitHub Actions emulator and say so.
- **Not covered by this testing:** a real camera, microphone, GPU speed, or accuracy on real Indian meals. These need your phone and weighed meals, and the README will not claim an accuracy figure.
