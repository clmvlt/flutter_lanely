import 'package:lanely/core/network/api_client.dart';

class AccountApi {
  AccountApi(this._client);

  final ApiClient _client;

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) => _client.put(
    '/me/password',
    data: {'currentPassword': currentPassword, 'newPassword': newPassword},
  );
}
