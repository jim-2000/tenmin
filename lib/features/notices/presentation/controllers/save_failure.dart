import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'save_failure.g.dart';

// A failed save the UI should report; identity equality makes every failure a new event.
sealed class SaveFailure {
  const SaveFailure();
}

class MarkReadFailure extends SaveFailure {
  const MarkReadFailure(this.noticeId);

  final String noticeId;
}

class MarkAllReadFailure extends SaveFailure {
  const MarkAllReadFailure();
}

// One-shot channel from the controller to the screen, which shows the snackbar.
@Riverpod(keepAlive: true)
class SaveFailureEvents extends _$SaveFailureEvents {
  @override
  SaveFailure? build() => null;

  void report(SaveFailure failure) => state = failure;
}
