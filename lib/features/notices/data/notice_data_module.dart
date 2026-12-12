import 'package:flutter_riverpod/misc.dart';
import 'package:hive_ce/hive_ce.dart';

import 'package:tenmin/core/network/dio_factory.dart';
import 'package:tenmin/mock_server/fake_notice_api.dart';
import 'package:tenmin/mock_server/fake_notice_interceptor.dart';
import 'package:tenmin/features/notices/data/notice_repository_impl.dart';
import 'package:tenmin/features/notices/data/sources/notice_local_source.dart';
import 'package:tenmin/features/notices/data/sources/notice_remote_source.dart';
import 'package:tenmin/features/notices/domain/mock_api_switch.dart';
import 'package:tenmin/features/notices/domain/notice_repository.dart';

// Wires the data layer and returns provider overrides for the root ProviderScope.
List<Override> noticeOverrides(Box<bool> readFlags) {
  final api = FakeNoticeApi();
  final dio = createDio(interceptors: [FakeNoticeInterceptor(api)]);
  final repository = NoticeRepositoryImpl(
    NoticeRemoteSource(dio),
    NoticeLocalSource(readFlags),
  );

  return [
    noticeRepositoryProvider.overrideWithValue(repository),
    mockApiSwitchProvider.overrideWithValue(api),
  ];
}
