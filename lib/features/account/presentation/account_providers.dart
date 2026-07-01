import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanely/core/providers.dart';
import 'package:lanely/features/account/data/account_api.dart';
import 'package:lanely/features/auth/presentation/auth_controller.dart';
import 'package:lanely/features/auth/domain/device_session.dart';

final accountApiProvider = Provider<AccountApi>(
  (ref) => AccountApi(ref.watch(apiClientProvider)),
);

final sessionsProvider = FutureProvider.autoDispose<List<DeviceSession>>(
  (ref) => ref.watch(authApiProvider).getSessions(),
);
