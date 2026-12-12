// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mock_api_switch.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(mockApiSwitch)
final mockApiSwitchProvider = MockApiSwitchProvider._();

final class MockApiSwitchProvider
    extends $FunctionalProvider<MockApiSwitch, MockApiSwitch, MockApiSwitch>
    with $Provider<MockApiSwitch> {
  MockApiSwitchProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockApiSwitchProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockApiSwitchHash();

  @$internal
  @override
  $ProviderElement<MockApiSwitch> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MockApiSwitch create(Ref ref) {
    return mockApiSwitch(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MockApiSwitch value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MockApiSwitch>(value),
    );
  }
}

String _$mockApiSwitchHash() => r'db66c94f8b9aba974ccca260a3cb633600a34d1f';
