// Error raised by the fake API; a null status code means "no connection".
class FakeApiException implements Exception {
  const FakeApiException([this.statusCode]);

  final int? statusCode;

  bool get isOffline => statusCode == null;
}
