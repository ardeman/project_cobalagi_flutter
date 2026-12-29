# Coba Lagi

A coding-learning app for children, in Bahasa Indonesia and English. Koba the robot explores planets in space, one coding idea per planet.

- **Picture blocks** for pre-readers (about 4–7), with voice instructions.
- **Typed code** for readers (about 7–14+): the same program as text, a tap away from the blocks.

A short, voice-led warm-up game picks each child's starting point; after every lesson the app chooses to advance, practise or review.

> **Status:** version 2.11.1 (build 30). On [GitHub Releases](https://github.com/ardeman/project_cobalagi_flutter/releases). Waiting for review on the [App Store](https://apps.apple.com/app/id6823508005) (iPhone, iPad and Mac), and sent to [Google Play](https://play.google.com/store/apps/details?id=com.ardeman.cobalagi) production at a full rollout on 2026-12-16. The app has been on both stores since 2026-10-30.

Website: [cobalagi.ardeman.com](https://cobalagi.ardeman.com) (source in `website/`).

## Screenshots

<table>
  <tr>
    <td width="50%" valign="top">
      <img src="website/screenshots/adventure-map.png" alt="The adventure map in space with ten planets, the Warm-up planet first"><br>
      <b>Adventure map:</b> one planet per idea, with stars and a sticker book.
    </td>
    <td width="50%" valign="top">
      <img src="website/screenshots/warm-up-island.png" alt="The Warm-up planet with six picture games and their stars"><br>
      <b>Warm-up planet:</b> counting, colours, shapes, patterns, left and right, and steps.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="website/screenshots/hint-loops-03.png" alt="A Loops puzzle: the hint shows the blocks along a dotted trail"><br>
      <b>Hint:</b> the level's own blocks along the route; asked again, the shape that repeats.
    </td>
    <td width="50%" valign="top">
      <img src="website/screenshots/play-code.png" alt="The same puzzle as typed code, coloured like the blocks"><br>
      <b>Typed code:</b> readers type the program; commands share their blocks' colours.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="website/screenshots/play-functions.png" alt="A Magic Block puzzle: the star row holds a stair step"><br>
      <b>Magic Block:</b> build your own block once, then use it again and again.
    </td>
    <td width="50%" valign="top">
      <img src="website/screenshots/play-otherwise.png" alt="An Otherwise puzzle: the two-row eye block in a hedge maze"><br>
      <b>Otherwise:</b> if the path is clear, step; otherwise, turn.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="website/screenshots/play-variables.png" alt="A Step Box puzzle: the box holds 3, used by two moves"><br>
      <b>Step Box:</b> save a number once and move by it.
    </td>
    <td width="50%" valign="top">
      <img src="website/screenshots/sticker-book.png" alt="The sticker book with earned and empty stickers"><br>
      <b>Sticker book:</b> a sticker for every finished planet and Warm-up game.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="website/screenshots/solved.png" alt="A solved puzzle with a cheer and a Next button"><br>
      <b>Solved:</b> varied cheers, then back to the planet (or the map once the planet is complete).
    </td>
    <td width="50%" valign="top">
      <img src="website/screenshots/parent-placement.png" alt="Parent area dialog for choosing a child's starting planet"><br>
      <b>Parent area:</b> behind a grown-up check; rename a player or change their picture, set the starting planet or replay the warm-up.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="website/screenshots/parent-progress.png" alt="A child's progress report with puzzles, play time and planets"><br>
      <b>Progress report:</b> (sponsor feature) puzzles, play time and every planet.
    </td>
    <td width="50%" valign="top">
      <img src="website/screenshots/adventure-map-id.png" alt="The adventure map in Bahasa Indonesia"><br>
      <b>Bahasa Indonesia:</b> every screen in Indonesian and English.
    </td>
  </tr>
</table>

## Getting started

Install the [Flutter SDK](https://docs.flutter.dev/get-started/install) (stable channel; built with Flutter 3.47.8) and the toolchain for your platform; `flutter doctor` checks it. Then:

```sh
flutter pub get
git config --local core.hooksPath .githooks   # commit-message check, once per clone
flutter run                                   # pick a device, or: flutter run -d chrome
```

Package name `cobalagi`, app ID `com.ardeman.cobalagi`.

Separate projects (the promo video project, the Dahlunas payment service) are found through `external-projects.json`: copy `external-projects.example.json` to it and point each section's `folder`, `readme` and `rules` at your checkouts. Like `.env`, the copy is not committed.

## Commands

| Task | Command |
| --- | --- |
| Run (debug) | `flutter run -d <device>` |
| Format, analyze, test | `dart format .`, `flutter analyze`, `flutter test` |
| On-device tests (real app and audio) | `flutter test integration_test -d macos` |
| End-to-end run with screenshots (new player, warm-up, story, a lesson, parent area) | `flutter test integration_test/app_flow_test.dart -d <device> > run.log`, then `dart run tool/collect_screenshots.dart run.log <folder>` |
| Release build | `flutter build <apk\|appbundle\|ipa\|web\|macos\|linux\|windows>` |
| Android APKs, one per architecture | `flutter build apk --release --split-per-abi` |
| Publish a GitHub Release by hand (`--dry-run` builds only; `--latest` for a full release) | `tool/release_apks.sh` |
| Download counts of the GitHub Releases, per platform | `tool/download_counts.sh` |
| Clicks on the website's download buttons, last 30 days (or `7`, …) | `tool/click_counts.sh` |
| Linux and Steam Deck AppImage | `tool/build_appimage.sh` |
| Steam library artwork | `tool/steam_art.sh` |

**Checks**: run all three before every commit; they must pass with no errors or warnings:

```sh
dart format --set-exit-if-changed . && flutter analyze && flutter test
```

**Commit subjects** follow `type(scope)!: description`, with an optional scope and `!` for breaking changes. Types: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`, `revert`. Example: `feat(profiles): add avatar picker`. The `.githooks/commit-msg` hook rejects other subjects, default merge and revert messages included.

## Project layout

```text
lib/
  main.dart        Opens storage, wires services, starts the app
  app/             App widget, router, theme, l10n (ARB files + generated code)
  core/            Shared services: storage, settings, entitlement, audio, responsive, gamepad, widgets
  engine/          Pure Dart: instruction set, levels, interpreter, solver and puzzle generator
  learning/        Pure Dart: skill graph, mastery, advance/practice/review rules, warm-up, stickers, story
  features/        One folder per feature (data/, cubit/, view/)
test/              Mirrors lib/
integration_test/  Tests that drive the real app on a device
tool/              Developer scripts: voice, sound, screenshots, releases, 3D models
branding/          Koba, the ship and the app icon (see branding/README.md)
store/             Store listings, changelogs, releases.json and slide rendering
website/           The site for cobalagi.ardeman.com
click_counter/     Cloudflare Worker counting the site's download clicks
assets/config/     Skill map, learning thresholds, placement rules, warm-up games, demos, donations
assets/levels/     Hand-made lesson packs, one per concept
assets/audio/      Voice clips (<language>/<clipId>.mp3), sfx/ and music/
assets/avatars/    The emoji players pick, still and moving (see its README)
assets/fonts/      Fredoka for all text, DynaPuff for the names (built, with the website's copies, by tool/build_fonts.py)
android/ ios/ web/ macos/ linux/ windows/   Platform runners, mostly generated
```

## Typed code

Readers can switch any puzzle to a small teaching language. It compiles to the same `Program` as the blocks, with the same lesson limits, and commands share their blocks' colours. Command names are the same in both languages:

```text
define star {
  move();
  turn_right();
}
repeat(3) {
  if_path_clear {
    move();
  } otherwise {
    turn_left();
  }
}
steps = 3;
move(steps);
until_flag {
  move();
}
star();
```

Repeats take counts from 1 to 9 and `//` starts a comment. Command buttons offer only the lesson's palette.

## Voice-over

Every clip is listed in `lib/core/audio/voice_clips.dart` with its words and its speaker: Koba (tours, goals, hints, cheers, demos, in the first person) or the narrator (warm-up questions, announcements, the story's narration). Missing clips are skipped silently. Clips live in `assets/audio/<language>/<clipId>.mp3` and are committed.

**ElevenLabs** makes the Indonesian, English, Acehnese, Javanese and Sundanese clips. Put the API key in `.env` (copy `.env.example`; git-ignored). Voices, models and settings are in `tool/elevenlabs.json` under `voices.<speaker>.<language>`. Shipping clips needs a paid plan with a commercial license.

```sh
dart run tool/generate_voice.dart --voices    # list voices in the account
dart run tool/generate_voice.dart --sample    # 5 sample lines per language, in build/voice_samples/
dart run tool/generate_voice.dart             # every missing clip
dart run tool/generate_voice.dart --only cheer_celebrate_1   # redo one clip
dart run tool/generate_voice.dart --speaker koba --force     # redo one speaker's clips
dart run tool/design_voice.dart               # Voice Design previews for Koba
dart run tool/design_voice.dart --save <generated_voice_id>  # keep a preview as a voice
```

Clips are stored as mono MP3 at `output_format` in `tool/elevenlabs.json` (22.05 kHz, 32 kbps). Generating a clip still trims silence and evens the level, then encodes at that rate. After the format changes, re-encode clips already in the repo (this does not trim or re-level them):

```sh
dart run tool/reencode_voice.dart            # every bundled language
dart run tool/reencode_voice.dart --lang id  # one language
dart run tool/reencode_voice.dart --check    # confirm the format, and that each clip decodes
```

### Regional languages

Javanese, Sundanese and Acehnese use direct text-to-speech with `eleven_v4`. Generate missing clips with `dart run tool/generate_voice.dart --lang jv`, `--lang su` or `--lang ace`. Javanese sets `language_code: jv` and Acehnese sets `language_code: ace` (Decisions, 2026-10-25 and 2026-12-16). Sundanese leaves the language for the model to infer. Javanese and Sundanese shipped in 2.10.0. On 2026-12-16 their screen text was rewritten toward everyday child speech and the clips were regenerated; a native speaker can still correct the words and the pronunciation. Acehnese is offered; the user approved the samples on 2026-12-16. The words on screen have no vowel marks; `tool/speech/ace_vowels.json` restores them only in the text sent to ElevenLabs. Sounds the marks still mispronounce are written there in IPA.

Minangkabau needs native recordings (Decisions, 2026-10-24). A native speaker reads the lines, and ElevenLabs speech-to-speech turns each reading into Koba's or the narrator's voice, keeping the pronunciation and removing background noise. Minangkabau has `"recordings": true` in `tool/elevenlabs.json`. Raw recordings stay in the git-ignored `recordings/min/`.

```sh
dart run tool/generate_voice.dart --lang ace --sample            # 5 Acehnese lines, to listen
dart run tool/record_voice.dart --lang min                      # record at the Mac, in your own terminal
dart run tool/record_voice.dart --mics                          # list microphones; pick one with --mic <index>
dart run tool/record_voice.dart --lang min --sheet              # script sheet for a speaker recording on a phone
dart run tool/record_voice.dart --lang min --import <folder>    # their files, named 001, 002…
dart run tool/generate_voice.dart --lang min --sample           # convert 5 lines first, to listen
dart run tool/generate_voice.dart --lang min                    # convert every recorded line
```

Sheet numbers follow `VoiceClips.all`, so make a new sheet when clips are added. Until every clip is recorded, a language plays the Indonesian clips and stays out of the language picker. Then list `assets/audio/<lang>/` in `pubspec.yaml` and drop `voiced: false` from its `AppLanguage`; `test/app/languages_test.dart` checks both.

### Sound effects, music and test voices

```sh
dart run tool/generate_sfx.dart               # missing sound effects (prompts in tool/sound_effects.json)
dart run tool/generate_sfx.dart --only goal   # redo one
dart run tool/generate_music.dart --force     # a new background theme (prompt in tool/music.json)
dart run tool/test_voices.dart                # placeholder clips from the Mac's voices (needs ffmpeg)
dart run tool/test_voices.dart --clean        # remove them
```

The API key needs the *Sound Effects* and *Music* permissions. Test voices may not ship: they leave the git-ignored marker `assets/audio/TEST_VOICES`, and release builds refuse to build while it exists.

After adding or replacing clips, Android builds may keep an old asset list: run `flutter clean` first.

## Release (Google Play)

**Once:** create an upload key and back it up outside this Mac, since updates can't be published without it.

```sh
"/Applications/Android Studio.app/Contents/jbr/Contents/Home/bin/keytool" -genkey -v -keystore ~/cobalagi-upload.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

Then create `android/key.properties` (git-ignored); without it release builds are debug-signed, which Play rejects:

```properties
storeFile=/Users/<you>/cobalagi-upload.jks
storePassword=<password>
keyAlias=upload
keyPassword=<password>
```

**Play Console:**

- **Release track:** future releases go directly to Production after the checks and builds below. Closed testing was used to meet Google's requirement before the first launch; it is not part of the ongoing release workflow.
- **Donations:** one-time products with the ids in `assets/config/donations.json`. Prices: US $0.99, $2.99 and $4.99; Indonesia Rp 5,000, 19,000 and 49,000, the same as the App Store's tips. Any of them unlocks the sponsor plan. Test with license testers.
- **Families policy:** target audience children, no ads, no data collection, no internet permission. Privacy policy: `https://cobalagi.ardeman.com/privacy.html`.

### Bump and build checklist

1. **Version.** Raise the build number after `+` in `pubspec.yaml` by one. For the name, follow `AGENTS.md` → Version: if the previous build isn't live in a Google Play track yet, keep its name (`1.4.0+11` → `1.4.0+12`); otherwise raise MINOR for features or PATCH for fixes only.
2. **Release notes.** Write `store/changelogs/en-US/<build>.txt` and `store/changelogs/id/<build>.txt` (one `- ` line per change, plain words for parents, at most 500 characters, both saying the same), add `{ "build", "version", "date" }` to `store/releases.json`, then run `dart run tool/website_changelog.dart`.
3. **Listing text.** If a feature changes what `store/google_play/<locale>/full_description.txt` or `website/index.html` claim, update both languages.
4. **Screenshots, only when really needed:** when a screen they show looks clearly different from before. Otherwise skip this step and step 5. To update them, run `flutter test tool/screenshots --update-goldens`, `tool/screenshots/export.sh` and `store/render.sh`. Headless Chrome is sometimes killed mid-render (exit 137): run `store/render.sh` again until it exits 0 and `ls store/google_play/*/phone_screenshots/*.png store/google_play/*/screenshots/*.png | wc -l` gives 32.
5. **Drop render noise.** The solved and warm-up screens pick a random cheer and confetti on every render. If those screens didn't change, restore them: `git checkout -- 'store/google_play/*/6-solved.png' website/screenshots/solved*.png website/screenshots/phone-solved*.png website/screenshots/warm-up-pattern*.png website/screenshots/phone-warm-up*.png website/screenshots/warm-up-colors*.png website/screenshots/phone-warm-up-colors*.png`. Look at every other changed slide before keeping it.
6. **Checks and builds.** Run the Checks, then `flutter build appbundle --release` (for Play) and `flutter build apk --release --split-per-abi`.
7. **Upload the Play bundle** with gcloud application-default credentials. The token from `gcloud auth application-default print-access-token` must include the `androidpublisher` scope; `gcloud auth print-access-token` does not. Send `X-Goog-User-Project` set to `quota_project_id` in `~/.config/gcloud/application_default_credentials.json`. Create an edit for `com.ardeman.cobalagi`, upload `build/app/outputs/bundle/release/app-release.aab`, read the production track, then replace its completed release with this version code at status `completed` and the notes from both changelog files (`id` and `en-US`). Commit the edit. Say which listing items changed (Store listing → Updating the Play listing), naming the Play Console field for each and marking slides that changed only slightly as optional. When the user says the listing is uploaded, mark that build `"listing": true` in `store/releases.json`.
8. **Commit and push only when asked**, as two commits: the feature work, then `build: bump version to <name>+<build>` with `pubspec.yaml`, `store/` and `website/`. Pushing the version change publishes the GitHub Release; watch it with `gh run watch $(gh run list --workflow release-apks.yml --limit 1 --json databaseId --jq '.[0].databaseId') --exit-status`.
9. **Full release on GitHub.** The workflow publishes every build as a pre-release by default. When the user confirms it is ready for a full GitHub release, mark it the latest full release: `gh release edit 'v<name>+<build>' --prerelease=false --latest`. Google Play may still offer an older version; approval of the same version on Google Play is not required.

### Checking UI changes

- **Renders:** `flutter test tool/screenshots --update-goldens --plain-name '<test>'` (for example `'tablet en map'`) draws a screen into `tool/screenshots/out/`. For a screen without a test, add a temporary `testWidgets` there and remove it with its `out/*tmp-*` images afterwards. Renders draw plain blurs, not liquid-glass shaders.
- **Emulators** (AVDs `Pixel_9a`, `Redmi_Pad_2`): start one with `~/Library/Android/sdk/emulator/emulator -avd <name> &`, drive the app from a temporary test in `integration_test/` (`flutter test integration_test/<file> -d emulator-5554`), print a marker at each step and grab `adb exec-out screencap -p` when it appears. Set orientation in the test with `SystemChrome.setPreferredOrientations`; the emulator's own rotation is unreliable.
- **Real Android phones:** first check for a store copy (`adb shell pm list packages com.ardeman.cobalagi`, installer in `adb shell dumpsys package com.ardeman.cobalagi`). A debug install over a Play copy fails its signature check, and Flutter then uninstalls the Play copy, wiping its players and progress, so ask the phone's owner first. Keep the screen on while testing with `adb shell svc power stayon usb` (wake it with `adb shell input keyevent KEYCODE_WAKEUP`) and turn that off with `svc power stayon false` afterwards; on some phones (Pixel 5) the charging screensaver still locks it unless `screensaver_enabled` is off.
- **iPhone Duo simulator** (iOS 27.1): fold it closed, half or open with the posture buttons under its screen in the Simulator app; `simctl` has no fold command, and `xcrun simctl io … screenshot` comes out black for its displays. To see a fold, render the screen in a temporary widget test instead (copy `_pumpApp` from `test/side_insets_test.dart`, set `tester.view.displayFeatures`, `captureImage`). A player can be seeded by appending sembast lines (`profiles` and `learners` stores) to the app's `cobalagi.db` while the app is stopped.

## Launch updates

On Android the app asks Google Play for an update at launch and when it returns to the foreground. The splash waits up to two seconds; a later answer (within 30 seconds) shows on the player picker. The notice lets the child keep playing; updating needs the parent gate. A skipped version isn't offered again, but the parent area's "Check for updates" button always asks. Offline devices, missing stores and slow checks play on without a notice. Other platforms skip the check.

To test the real flow, install an older build from a Play test track, then make a higher version code available to that account ([Google's guide](https://developer.android.com/guide/playcore/in-app-updates/test)).

## macOS

```sh
flutter build macos --release --dart-define=GITHUB_RELEASE=true # GitHub build → build/macos/Build/Products/Release/Coba Lagi.app
flutter build macos --release --dart-define=APP_STORE=true      # Mac App Store build: tips, no unlock codes
```

- Needs macOS 12+ and Xcode. Plugins come through Swift Package Manager, without CocoaPods. **Apple Silicon only** (`ARCHS = arm64`): Xcode 27's `lipo -verify_arch` breaks Flutter 3.41's universal build; remove that setting once Flutter handles it.
- **Mac App Store upload** (from the command line, no Organizer needed):
  1. Run the App Store build command above.
  2. `xcodebuild -workspace macos/Runner.xcworkspace -scheme Runner -configuration Release -archivePath build/macos/CobaLagi.xcarchive archive`
  3. Export with `xcodebuild -exportArchive -archivePath build/macos/CobaLagi.xcarchive -exportPath build/macos/export -exportOptionsPlist <plist> -allowProvisioningUpdates`, where the plist sets `method` `app-store-connect`, `signingStyle` `automatic` and the `teamID` from `macos/Runner.xcodeproj`. Leave out the `-authenticationKey*` flags: the App Store Connect API key can't use Apple's cloud-managed distribution certificates, so only the Apple ID signed in to Xcode can sign the export.
  4. `xcrun altool --upload-app --type macos -f "build/macos/export/Coba Lagi.pkg" --apiKey "$ASC_KEY_ID" --apiIssuer "$ASC_ISSUER_ID"`
- **iOS upload** is simpler: `flutter build ipa --release` signs locally, then `xcrun altool --upload-app --type ios -f build/ios/ipa/*.ipa` with the same API key flags.
- **GitHub build:** CI (`.github/workflows/macos.yml`) signs it with Developer ID, notarizes it and adds `CobaLagi-macOS.zip` to each release. Secrets: `MACOS_CERTIFICATE_P12_BASE64`, `MACOS_CERTIFICATE_PASSWORD`, `APPLE_API_KEY_P8`; without them the job skips with a warning. **The certificate expires on 2 February 2027:** before then, create a new one (Xcode → Settings → Apple Accounts → Manage Certificates → + → Developer ID Application) and replace both certificate secrets.
- Release builds run in the sandbox with no network (`macos/Runner/Release.entitlements`). The window opens at 1280 × 800 and can't shrink below 960 × 600.

## Linux and Steam Deck

```sh
tool/build_appimage.sh   # → build/release/CobaLagi-x86_64.AppImage (x86_64 Linux only; CI builds it for every release)
```

- One AppImage for Linux PCs and the Steam Deck, bundling GTK and GStreamer, built on Ubuntu 22.04 for the oldest glibc. Its name never changes, so updating is replacing the file.
- **Adding it to Steam:** each release carries `linux/steam/CobaLagi-Steam-Installer.desktop`. Double-clicked in Desktop Mode, it runs `linux/steam/CobaLagi-Steam-Installer.sh` from `master`, which downloads the newest AppImage into `~/Applications`, adds or updates a "Coba Lagi" non-Steam shortcut with its library artwork (`linux/steam/artwork/`, from `tool/steam_art.sh`) and adds "Uninstall Coba Lagi" to the menu. Running it again updates without duplicating. `STEAM_DIR=<folder>` points it at a test copy of Steam.
- **Controllers** work on every platform, without touching the screen; the button map is in `AGENTS.md` → Conventions, the code in `lib/core/gamepad/`. On the Deck a text field opens Steam's on-screen keyboard. In Steam, keep the controller layout on "Gamepad".
- The window opens at 1280 × 800 (the Deck's screen). Free plan only; unlock codes work.

## Windows

```sh
flutter build windows --release   # → build/windows/x64/runner/Release/cobalagi.exe (builds only on Windows)
```

- CI (`.github/workflows/windows.yml`) builds it whenever `windows/` or `pubspec.lock` changes, and adds `CobaLagi-Windows-x64.zip` (no install needed) to each release.
- Not code-signed yet, so SmartScreen warns on the first run (More info → Run anyway).
- Progress is saved under the company and product names in `windows/runner/Runner.rc`; changing them loses it. Free plan only; unlock codes work.

## Website

`website/` is published to [cobalagi.ardeman.com](https://cobalagi.ardeman.com) by GitHub Pages on every push to `master` that changes it (`.github/workflows/pages.yml`). Preview with `open website/index.html`, adding `?lang=en` or `?lang=id`.

Clicks on its download buttons are counted by `click_counter/`, a Cloudflare Worker with a D1 database. Test it with `node --test click_counter/*.test.mjs`. After changing it, run `npx wrangler@4 deploy` in that folder (first `npx wrangler@4 d1 migrations apply cobalagi-clicks --remote` for a new migration).

The statistics page (`website/stats.html`, `stats.js`) shows those clicks (from the Worker's `/stats.json`) with GitHub's download counts, which `tool/website_downloads.sh` saves into the site as it is published: on every push and every three hours. Its history chart needs downloads per day: Google Play reports them all, Apple only for a year, and GitHub never (only totals), so the App Store's and GitHub's past days are carried over from the live site (`app_store.json`, `github_days.json`) each time, and publishing stops when they can't be read. `tool/app_store_downloads.mjs` saves the App Store's in the same way, from Apple's sales reports, with a key that has only the Sales role (repository secrets `ASC_SALES_KEY`, `ASC_SALES_KEY_ID`, `ASC_ISSUER_ID`, `ASC_VENDOR_NUMBER`). `tool/google_play_downloads.mjs` does the same from Play Console's monthly install reports, as a Google service account that may only read them; GitHub signs in as it without a stored key (Workload Identity Federation; repository variables `GOOGLE_IDENTITY_PROVIDER`, `GOOGLE_SERVICE_ACCOUNT`, `GOOGLE_PLAY_BUCKET`; both have tests: `node --test tool/*.test.mjs`). Run the first script before previewing the page. GitHub pauses the schedule after 60 days without activity in the repository; a push or starting the workflow by hand publishes fresh counts.

## Branding

Koba, its ship and the app icon are built from the files in `branding/`; see [branding/README.md](branding/README.md). After changing the icon, run `branding/render.sh`.

## Store listing

**Google Play** (`store/google_play/<locale>/`, `id` and `en-US`): `title.txt` (30 characters), `short_description.txt` (80), `full_description.txt` (4,000), `feature_graphic.png` (1024 × 500), `screenshots/` (tablets, 1920 × 1080) and `phone_screenshots/` (1080 × 1920). Release notes for every store, GitHub and the website are in `store/changelogs/<locale>/<build>.txt`.

**Screenshots** come from the real app with sample data: `flutter test tool/screenshots --update-goldens && tool/screenshots/export.sh` renders every screen for the website and on every store device (`_devices` in `tool/screenshots/screenshots_test.dart`), and `store/render.sh` puts them in their device frames as slides. The frames are git-ignored: run `tool/fetch_bezels.sh` once on a new machine. Each set has eight slides, and every device appears held both ways at least once.

### Updating the Play listing

Play Console → Grow → Store presence → Main store listing, once per language: Indonesian (`id`, the default) and English (`en-US`, under "Manage translations").

| Play Console field | File |
| --- | --- |
| App icon | `branding/play_store_icon.png` |
| Feature graphic | `store/google_play/<locale>/feature_graphic.png` |
| Phone screenshots | `store/google_play/<locale>/phone_screenshots/1-…8-*.png` |
| 7-inch and 10-inch tablet screenshots | `store/google_play/<locale>/screenshots/1-…8-*.png` (the same set in both) |
| App name, short and full description | `title.txt`, `short_description.txt`, `full_description.txt` |
| Video | The landscape promo's YouTube link |
| Release notes (in the release) | `store/changelogs/<locale>/<build>.txt` |

When the user asks, the same can be done with the API and the credentials of Bump and build step 7, in one edit: `PATCH …/listings/<locale>` with `fullDescription`, then for each image type (`featureGraphic`, `phoneScreenshots`, `sevenInchScreenshots`, `tenInchScreenshots`) `DELETE` the old images and upload the files in order. Compare each image's `sha256` with the files before committing the edit, and don't open another edit meanwhile: it can invalidate this one.

By hand: delete the old slides first (Play takes at most eight), then upload 1 to 8 in order. To see what changed since the listing on Play (the newest build marked `"listing": true` in `store/releases.json`): `git diff --stat $(git log -1 --format=%h --grep 'bump version to .*+<build>$') -- store/ branding/play_store_icon.png`.

### App Store listing

`store/app_store/<locale>/` (`id` first, `en-US`) holds one listing for iOS, iPadOS and macOS, in fastlane's file names: `name.txt` (30), `subtitle.txt` (30), `keywords.txt` (100, commas without spaces, no words from the name or subtitle), `promotional_text.txt` (170), `description.txt` (4,000) and `screenshots/{iphone,ipad,mac,duo}/`, plus `header_and_search_results.txt`, which says where that locale's Header and Search Results videos are. `test/store/store_text_test.dart` checks the limits and the words Apple forbids.

| App Store Connect setting | Value |
| --- | --- |
| Category | Education |
| Content Rights | No third-party content |
| App Privacy | Data Not Collected; privacy policy `https://cobalagi.ardeman.com/privacy.html` |
| Age rating | Parental controls yes, every capability and content question no (4+), then Made for Kids, ages 6–8 |
| Support URL | `https://cobalagi.ardeman.com` |
| App Review notes | Paste `store/app_store/review_notes.txt`; it answers the Kids Category questions up front. After replying to a review message: Update Review, then Resubmit |
| In-app purchases | Non-Consumable tips with the ids in `assets/config/donations.json`, at the same prices as on Play, with Family Sharing on |
| Text and screenshots | `store/app_store/<locale>/`, slides 1 to 8 in order |
| Header and Search Results | The videos named in `store/app_store/<locale>/header_and_search_results.txt` (they live in the video project); there are no stills |
| Version release | Automatic, for iOS and macOS |

Upload iOS builds made with Xcode 27.1 or later, so the app reaches the iPhone Duo's screen edge.

### Promo videos

Promos are made in a separate repo, the video project (`video_marketing` in `external-projects.json`; its README has the commands and upload steps). This repo only records the gameplay frames they use, again whenever the demos or story scenes look different (about 30 minutes):

```sh
VIDEO_FRAMES=1 flutter test tool/screenshots --update-goldens --plain-name 'video frames'   # → tool/screenshots/out/video/
```

## Roadmap

**Done:** the engine, picture blocks and typed code; the learning loop and the warm-up placement; eleven planets (Warm-up, Directions, Step by step, Loops, Magic Block, Look ahead, Step Box, Fix it!, Until the flag, Otherwise, Teach Koba) with "Watch me!" demos; hints, stickers, sound, music and Koba's voice; the Star fuel story; game controllers and folding phones; moving a child to another device with a progress file (parent area); releases on the App Store, Google Play (closed test, then production access) and GitHub. Teach Koba ships in 2.11.0; a hand check on a real phone and a native word review of the new lines can still improve later builds (see Next). The reasons behind each choice are in `AGENTS.md` → Decisions.

### Next: more platforms

Still to check on real devices once a release carries them:

- **iPhone and iPad:** split view and music mixing with other apps.
- **iPhone Duo:** the app folded and unfolded, upright and sideways; upload the Duo screenshots (`store/app_store/<locale>/screenshots/duo/`), required from April 2027.
- **Mac (GitHub build):** the zip opens without a warning on another Mac.
- **Windows:** starts, sound, saving, a controller and the minimum window size.
- **Steam Deck:** touch, the controls, the 1280 × 800 screen, audio and Game Mode.

### Next: promo videos

1. **Upload** (by hand): the videos in the video project's `out/`, replacing the old YouTube promos, Koba's short (`short-<lang>`) on every platform with its captions, and the App Store header and search-result videos. Their YouTube text (`<video>.youtube.txt`) was regenerated for the live Google Play on 2026-10-30; paste it into each upload.
2. **Landing page:** put Koba's short's YouTube ids in the `video-short` card in `website/index.html` (`data-video`/`data-en-video`, `href`/`data-en-href`), and the main promo's ids if it was re-uploaded.

### Next: checking the story

The story scenes wait for the user's look on a device before more story work (the intro and endings may move onto the real board next):

1. **Arrival scenes** for planets 3–9 now play on the real board; open each at `/child/<id>/story/arrival-<concept>` and fix what looks off.
2. **Tester feedback** (2026-10-21): confirm the story shelf (the map's ⧉) answers "replay an arrival scene", and whether anything in the scenes still looks misplaced since planets became flat floating pieces.

### Next: buying on the website

Sponsors without store billing (GitHub builds) will buy through Dahlunas, Ardeman's payment service, which emails a signed code. Payments go through Midtrans in a shop on Dahlunas's own domain (Midtrans requires checkout on the shop's own site), so Coba Lagi only links to it. Dahlunas is a separate repo (`payment_service` in `external-projects.json`; `code_format` is the code's spec). The app side is done: "Have a code?" checks the code offline (`PurchasedCodes`, `lib/core/entitlement/purchased_code.dart`), only in builds made with `--dart-define=GITHUB_RELEASE=true` (`tool/release_apks.sh`, `tool/build_appimage.sh` and the macOS and Windows workflows pass it). Coba Lagi is Dahlunas project 1, and product 1 unlocks the sponsor plan (`purchased_codes` in `assets/config/donations.json`). The production public key (key id 2) is bundled. Key 1 is Dahlunas's sandbox key (`sandbox_public_keys`): anyone can get a sandbox code without paying, so only debug and profile builds take it, when made with `--dart-define=DAHLUNAS_SANDBOX=true`; release builds ignore it. To test a sandbox purchase, run `flutter run -d macos --dart-define=GITHUB_RELEASE=true --dart-define=DAHLUNAS_SANDBOX=true`, buy on Dahlunas's development service, and enter the emailed code under "Have a code?" in the parent area. `privacy.html` describes buying a code.

1. **Buying:** "Buy a code" links to `https://dahlunas.ardeman.com` are on `website/support.html` (in the menu of every page) and in the donation sheet (parent area, behind the parent gate, GitHub builds only, via `url_launcher`). Until Midtrans approves the account, the shop says it does not take payments yet.

### Next: regional languages

Javanese and Sundanese have generated voices and shipped in 2.10.0 before a native speaker's review (the user's choice). On 2026-12-16 their words were rewritten toward everyday child speech and the clips regenerated in the unreleased 2.12.0; a native speaker can still correct them. Acehnese is offered in the app (everyday speech, `eleven_v4`, clips bundled 2026-12-16 after the user approved the samples). Minangkabau still needs recordings (see Voice-over → Regional languages).

1. **Check the texts:** a native speaker reads each ARB file and fixes stiff words. Acehnese was rewritten toward everyday speech on 2026-12-16 and the user approved its voice. Javanese and Sundanese were rewritten the same day (ngoko, and loma with `kuring` and `maneh`); a native speaker has not checked them.
2. **Record the voices:** Acehnese clips are generated. The user records Minangkabau. Javanese and Sundanese clips were regenerated from the new words on 2026-12-16; replace any line a native speaker marks as inaccurate.
3. **Tell people:** build 31 (2.12.0) names Acehnese in the release notes, the store descriptions and the website. Commit the version when asked, then upload the listing. A release that turns a language on is a new feature (minor version).

### Next: app size and memory

Google Play warned that build 28 (2.10.0) is much bigger: about 31 MB to 41 MB for arm64, nearly all of it the Javanese and Sundanese voice clips (4.4 MB each), which every device downloads. Each new language adds as much. From February 2027 Play also holds apps to new memory and optimisation thresholds.

1. **Smaller voice clips (done):** bundled clips are mono MP3 at 22.05 kHz and 32 kbps (`mp3_22050_32` in `tool/elevenlabs.json`). The API used to return 128 kbps and normalize stored 64 kbps; 32 kbps keeps the consonant band and about halves the voice download. `dart run tool/reencode_voice.dart` brings older clips in line. Listen to `play_how_to` in each language on a device. Play Asset Delivery per language is still the bigger fix, for Android only.
2. **Memory:** 2.10.0 and later are on Play. Watch Play Console → Android vitals → Memory. If it is near a threshold, measure the heaviest screens (map sky, play world, story scenes) on a real phone: decode pictures at their shown size, free voice and music players when a screen closes. Recheck in January 2027 either way.

### Next: Teach Koba on a device

1. **Check the sorting screen** on a real phone, upright and sideways, and on a half-folded phone: `test/features/examples/sorting_fit_test.dart` covers sizes in CI; still confirm by hand that a wrong bin shakes back, then "More pictures" / "Let's go", then the maze.
2. **Check the words:** a native speaker reads the new Teach Koba lines in the regional ARB files.

### Later

- **Koba celebration clip** (a time-boxed test after the Play launch): an AI clip of Koba celebrating, turned into a sprite sheet for Flame's `SpriteAnimation` on the solved card. Keep it only if Koba still looks like Koba.

## Documentation map

Each topic has one home. Update that file instead of copying its content elsewhere.

| File | Audience | Owns |
| --- | --- | --- |
| `README.md` | Everyone | Overview, setup, commands, layout, release steps |
| `AGENTS.md` | AI coding agents (and humans who want the rules) | Conventions, guardrails, definition of done, decisions |
| `CLAUDE.md`, `GEMINI.md` | Claude Code, Gemini CLI | Only an import of `AGENTS.md` |
| `.github/copilot-instructions.md` | GitHub Copilot (chat, code review) | Only a pointer to `AGENTS.md`; `copilot-setup-steps.yml` prepares its coding agent |
| `branding/README.md` | Whoever changes the art | Koba, the ship and the app icon |
| `LICENSE`, `NOTICE.md` | Everyone | Terms for the code (GPL-3.0), and for sounds, art, the fonts and the name |
| `website/` | Visitors of cobalagi.ardeman.com | The landing page, privacy policy and screenshots |
| `video_marketing.readme` in `external-projects.json` (separate repo) | Whoever makes the promo videos | Promo scripts, their YouTube text and uploads |
| `payment_service.readme` in `external-projects.json` (separate repo, Dahlunas) | Whoever works on purchases | Checkout, minting and the unlock code format |

Agents that follow the [AGENTS.md](https://agents.md) convention (Codex, Cursor, Copilot and others) read `AGENTS.md` directly.

## License

The code is free software under the [GNU General Public License v3.0 or later](LICENSE): you may use, study, share and change it, and anything you distribute that is built from it must be under the GPL too, with its source. Sounds, art and listing graphics are under CC BY-NC-ND 4.0, and the name and icon are not licensed for other apps; see [NOTICE.md](NOTICE.md). Third-party packages keep their own licenses.
