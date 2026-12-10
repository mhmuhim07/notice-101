# Notice 101

Notice 101 is a single-screen Flutter notice board built for a take-home assessment. Students can browse notices in English or Bangla, filter by unread or category, and tap a notice to expand it in place and mark it read immediately. A failed save rolls back the read state and shows a localized snackbar with a retry action.

## Screenshots

<p align="center">
  <img src="docs/screenshots/img.png" width="150" />
  <img src="docs/screenshots/img_1.png" width="150" />
  <img src="docs/screenshots/img_2.png" width="150" />
  <img src="docs/screenshots/img_3.png" width="150" />
  <img src="docs/screenshots/img_4.png" width="150" />
  <img src="docs/screenshots/img_5.png" width="150" />
</p>

## Video Demo

[Watch the demo video](https://drive.google.com/file/d/1LNgRf5SM8qhXORVPqnClO6QWAA8zKoqa/view?usp=sharing)
## How to run

`pubspec.yaml` constrains the Dart SDK to `^3.14.2` (tested locally with Flutter `3.50.2` and Dart `3.14.2`).

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

- **Switch language:** Tap the translate icon in the top-right app bar to toggle between English (`en`) and Bangla (`bn`).
- **Switch theme:** The app uses `ThemeMode.system`, so changing the device or emulator system appearance switches between light and dark mode.

## How to see each state

In debug builds (`kDebugMode`), a bug icon appears in the top-right app bar. Tapping it opens a debug menu with three one-shot toggles wired to `MockNoticeDataSource` through `NoticeNotifier` and `NoticeRepository`:

- **Fail next load:** Forces the next fetch to throw an error after the 5-second delay so you can verify the friendly error screen and its `Retry` button.
- **Fail next save:** Forces the next mark-as-read or mark-all-read call to fail so you can verify the optimistic rollback and the snackbar with `Retry`.
- **Return an empty list:** Forces the next fetch to return `[]` after the 5-second delay so you can verify the `No notices yet` empty state.

To see the loading state again, pull down to refresh or tap `Retry` on the error screen and wait during the 5-second delay.

## Key decisions

- **Feature-first layers without cross-layer leaks:** I grouped notice code under `features/notices/{data,domain,presentation}` and ensured domain and presentation never import `data/`.
- **Riverpod codegen and Freezed UI state:** I used `@riverpod` (`NoticeNotifier`) with a sealed Freezed `NoticeUiState` (`loading`, `success`, `empty`, `error`) so the UI handles every state exhaustively.
- **Optimistic updates with one-shot rollback events:** `NoticeNotifier` updates `isRead` and `unreadCount` immediately, rolls back only the affected IDs if saving fails, and emits a one-shot `NoticeSaveFailure` that `NoticesScreen` consumes via `ref.listen` to show a localized `Retry` snackbar without raw exception text.
- **Per-ID in-flight guard and disposal checks:** I tracked active single-notice saves in a `Set<String>` inside `NoticeNotifier` to ignore double taps on the same notice without blocking other notices, disabled `Mark all read` while `isMarkingAll` is true, and added `if (!ref.mounted) return;` after every `await`.
- **Persistence after confirmed save:** Read IDs are written to `SharedPreferences` (`NoticeLocalStorage`) only after `saveRead` or `saveAllRead` passes the failure check, and `markAllRead` sends only unread IDs.
- **Plain fake data source with a 5-second delay:** I implemented `MockNoticeDataSource` as a plain fake class reading `assets/mock/notices.json` after 5 seconds instead of a Dio mock adapter, which keeps the repository boundary clean and matches what the brief allows.
- **English and Bangla localization:** I used `easy_localization` with `assets/translations/en.json` and `bn.json` plus per-notice English and Bangla fields in the mock JSON so no user-facing text is hard-coded.
- **Theme tokens for light and dark mode:** I defined colours, spacing, radii, and `NoticeThemeExtension` in `lib/app/theme/` from the `#0891B2`, `#E6F6FA`, `#0F2530`, and `#E5484D` palette so both light and dark modes stay readable and read items fade back with lighter weight and reduced opacity.
- **Keeping `package:flutter/material.dart`:** `package:material_ui` is the replacement on newer Flutter builds, but I kept `package:flutter/material.dart` because Bangla Material localizations did not work with `easy_localization` and `material_ui`, and I silenced `deprecated_member_use` in `analysis_options.yaml`.

## What I cut

- **Pagination:** Not required by the brief; all 12 mock notices load in a single call.
- **Tests:** `test/widget_test.dart` is still the default counter smoke test and currently fails because I spent my time on the core app flows, states, and fixes.
- **Dio mock adapter and logging interceptor:** I used a plain fake data source behind `NoticeRepository` instead of wiring `dio` with a mock adapter and interceptor.
- **Swipe to mark read or unread with undo:** I left this optional bonus out to focus on finishing the core tap-to-expand, optimistic read, and rollback flows.

## What I would do with more time

- **Unit and widget tests:** Replace the default smoke test with notifier tests for optimistic mark-as-read, rollback on failure, the in-flight double-tap guard, and `markAllRead` rollback, plus widget tests for loading, empty, error, and caught-up states.
- **Dio mock adapter and logging interceptor:** Swap `MockNoticeDataSource` for a `dio` client backed by a mock adapter serving `GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, and `POST /notices/read-all`, with a debug logging interceptor.
- **Typed error handling:** Map network, timeout, and server failures to typed domain errors so each case can display a tailored localized message.
- **Pagination:** Add paged loading or infinite scroll once the notice feed grows beyond a fixed list.
- **Swipe actions with undo:** Support swiping to toggle read or unread state with an undo snackbar, including persisting unread overrides for notices that start as read in the mock data.
- **Relative timestamps with Bangla digits:** Format `published_at` into relative labels like `2 h ago` or `Yesterday` with localized Bangla numerals when full timestamps are available.
- **Accessibility semantics:** Add semantic labels announcing read or unread state for screen readers and verify text scaling across cards and chips.
- **Offline cache:** Cache the last fetched notice list locally so students can still read previously loaded notices when a refresh fails.

## AI usage

All AI prompts I used are logged in [AI_PROMPTS.md](AI_PROMPTS.md). I used AI to help plan the feature structure, review code, fix analyzer issues, and audit the project against the brief. I reviewed and understood every file and design choice in this repository.
