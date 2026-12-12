import 'package:dio/dio.dart';

import 'package:tenmin/core/network/url_container.dart';
import 'package:tenmin/mock_server/fake_api_exception.dart';
import 'package:tenmin/mock_server/fake_notice_api.dart';

// Routes Dio requests to FakeNoticeApi so the remote source uses real Dio code without a server.
class FakeNoticeInterceptor extends Interceptor {
  FakeNoticeInterceptor(this._api);

  final FakeNoticeApi _api;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final data = await _route(options);
      handler.resolve(
        Response(requestOptions: options, statusCode: 200, data: data),
      );
    } on FakeApiException catch (error) {
      handler.reject(_toDioException(options, error));
    }
  }

  Future<Map<String, dynamic>> _route(RequestOptions options) {
    final path = options.path;
    final isGet = options.method == 'GET';

    if (isGet && path == UrlContainer.notices) {
      final filter = options.queryParameters[UrlContainer.filterKey];
      return _api.getNotices(filter: filter as String?);
    }
    if (!isGet && path == UrlContainer.readAll) return _api.markAllRead();

    final match = UrlContainer.markReadPattern.firstMatch(path);
    if (!isGet && match != null) return _api.markRead(match.group(1)!);

    throw const FakeApiException(404);
  }

  DioException _toDioException(RequestOptions options, FakeApiException error) {
    if (error.isOffline) {
      return DioException.connectionError(
        requestOptions: options,
        reason: 'Mock API is offline',
      );
    }
    return DioException.badResponse(
      statusCode: error.statusCode!,
      requestOptions: options,
      response: Response(requestOptions: options, statusCode: error.statusCode),
    );
  }
}
