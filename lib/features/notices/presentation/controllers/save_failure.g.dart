// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_failure.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SaveFailureEvents)
final saveFailureEventsProvider = SaveFailureEventsProvider._();

final class SaveFailureEventsProvider
    extends $NotifierProvider<SaveFailureEvents, SaveFailure?> {
  SaveFailureEventsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saveFailureEventsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saveFailureEventsHash();

  @$internal
  @override
  SaveFailureEvents create() => SaveFailureEvents();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaveFailure? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaveFailure?>(value),
    );
  }
}

String _$saveFailureEventsHash() => r'fb530c4c75f4b4c056e86cfae216461e739b684c';

abstract class _$SaveFailureEvents extends $Notifier<SaveFailure?> {
  SaveFailure? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SaveFailure?, SaveFailure?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SaveFailure?, SaveFailure?>,
              SaveFailure?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
