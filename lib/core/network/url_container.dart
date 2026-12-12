// Single place for every API url used by the app.
abstract final class UrlContainer {
  static const String baseUrl = 'https://api.notice101.mock';

  static const String notices = '/notices';
  static const String readAll = '/notices/read-all';
  static String markRead(String id) => '/notices/$id/read';

  static const String filterKey = 'filter';
  static const String unreadFilter = 'unread';

  // Matches /notices/{id}/read and captures the id; used by the fake API router.
  static final RegExp markReadPattern = RegExp(r'^/notices/([^/]+)/read$');
}
