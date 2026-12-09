# Notice 101

## How to run
```
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```


## Key decisions
- Architecture: features/notices/{data,domain,presentation}; screens never import data layer
- State: Riverpod (annotation codegen), freezed UI state (loading/success/empty/error)
- Mark-as-read: optimistic update with rollback on failure
- Per-notice saving id instead of a global flag
- easy_localization for en/bn, theme tokens for colours/spacing, light + dark mode

## What I cut
- **Pagination:** not in the brief; 12 notices load in one call.
- **Tests:** no unit/widget tests. Priority went to the core flow and states.
- **Dio mock adapter:** I used a plain fake data source. It sits behind the repository, so a Dio-based client could replace it without touching domain or presentation.

## What I'd do with more time

- **Tests:** unit tests for the notifier covering optimistic mark-as-read, rollback on a failed save, the double-tap guard, and "Mark all read" rollback. Widget tests for the loading, empty, error and "You're all caught up" states.
- **Dio mock adapter:** replace the plain fake data source with a Dio client backed by a mock adapter that serves `GET /notices` and the read endpoints, so the repository talks to the same HTTP contract a real backend would. Add a logging interceptor for debug builds.
- **Real error handling:** map failures to typed errors (no connection, timeout, server error) so each shows a more specific, localized message, instead of one generic error screen.
- **Pagination:** add paging or infinite scroll to the notice list once the data is no longer a small fixed set.
- **Swipe actions:** swipe to mark a notice read or unread, with an undo snackbar.
- **Relative timestamps:** show "2 h ago", "Yesterday" and weekday labels once the data includes full dates, with Bangla digits and month names in the Bangla locale.
- **Accessibility:** add semantic labels so screen readers announce read and unread status, check contrast in light and dark mode, and support larger text sizes.
- **Offline cache:** keep the last fetched notices locally so the screen can still show content when a refresh fails.
- **Search:** let students search notices by title or body text.
- **CI:** run `dart format --set-exit-if-changed`, `flutter analyze` and `flutter test` on every push.

## AI usage
See AI_PROMPTS.md
##