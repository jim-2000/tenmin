// Domain error thrown by the repository so the UI never sees raw Dio errors.
class NoticeFailure implements Exception {
  const NoticeFailure(this.type);

  final NoticeFailureType type;

  @override
  String toString() => 'NoticeFailure(${type.name})';
}

// Broad failure kinds; the UI shows the same friendly text for all of them.
enum NoticeFailureType { network, server, unknown }
