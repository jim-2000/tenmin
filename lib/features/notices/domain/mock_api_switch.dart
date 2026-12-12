import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'mock_api_switch.g.dart';

// Dev-only controls that make the next mock call fail or return empty, once.
abstract interface class MockApiSwitch {
  bool get failNextLoad;
  bool get failNextSave;
  bool get emptyNextLoad;

  set failNextLoad(bool value);
  set failNextSave(bool value);
  set emptyNextLoad(bool value);
}

// Overridden in main.dart with the fake API instance.
@Riverpod(keepAlive: true)
MockApiSwitch mockApiSwitch(Ref ref) =>
    throw UnimplementedError('mockApiSwitchProvider must be overridden');
