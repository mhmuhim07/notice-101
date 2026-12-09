// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticeNotifier)
final noticeProvider = NoticeNotifierProvider._();

final class NoticeNotifierProvider
    extends $NotifierProvider<NoticeNotifier, NoticeUiState> {
  NoticeNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeNotifierHash();

  @$internal
  @override
  NoticeNotifier create() => NoticeNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeUiState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeUiState>(value),
    );
  }
}

String _$noticeNotifierHash() => r'41430a38cc2dcbeea9666a6ef4465b149b986264';

abstract class _$NoticeNotifier extends $Notifier<NoticeUiState> {
  NoticeUiState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticeUiState, NoticeUiState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeUiState, NoticeUiState>,
              NoticeUiState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
