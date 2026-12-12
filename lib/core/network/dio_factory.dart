import 'package:dio/dio.dart';

import 'package:tenmin/core/network/url_container.dart';

// Creates a Dio client with shared options; pass a fake interceptor to answer requests locally.
Dio createDio({List<Interceptor> interceptors = const []}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: UrlContainer.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
      responseType: ResponseType.json,
    ),
  );
  dio.interceptors.addAll(interceptors);
  return dio;
}
