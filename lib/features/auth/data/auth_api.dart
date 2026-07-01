import 'package:lanely/core/network/api_client.dart';
import 'package:lanely/features/auth/domain/company.dart';
import 'package:lanely/features/auth/domain/current_user.dart';
import 'package:lanely/features/auth/domain/device_session.dart';
import 'package:lanely/features/auth/domain/login_result.dart';

class AuthApi {
  AuthApi(this._client);

  final ApiClient _client;

  Future<Company> resolveCompany(String publicCode) async {
    final response = await _client.get(
      '/companies/by-code/$publicCode',
      auth: false,
    );
    return Company.fromJson(_asMap(response.data));
  }

  Future<LoginResult> login({
    required String companyCode,
    required String username,
    required String password,
  }) async {
    final response = await _client.post(
      '/auth/profile/login',
      auth: false,
      data: {
        'companyCode': companyCode,
        'username': username,
        'password': password,
      },
    );
    return LoginResult.fromJson(_asMap(response.data));
  }

  Future<LoginResult> loginWithGoogle({
    required String companyCode,
    required String idToken,
  }) async {
    final response = await _client.post(
      '/auth/driver/google',
      auth: false,
      data: {'companyCode': companyCode, 'idToken': idToken},
    );
    return LoginResult.fromJson(_asMap(response.data));
  }

  Future<CurrentUser> getMe() async {
    final response = await _client.get('/me');
    return CurrentUser.fromJson(_asMap(response.data));
  }

  Future<void> logout() => _client.post('/auth/logout');

  Future<List<DeviceSession>> getSessions() async {
    final response = await _client.get('/auth/sessions');
    final data = response.data;
    if (data is! List) return const [];
    return data
        .whereType<Map>()
        .map((e) => DeviceSession.fromJson(e.cast<String, dynamic>()))
        .toList();
  }

  Future<void> deleteSession(String sessionId) =>
      _client.delete('/auth/sessions/$sessionId');

  Future<void> revokeOtherSessions() =>
      _client.post('/auth/sessions/revoke-others');

  Map<String, dynamic> _asMap(Object? data) =>
      (data as Map).cast<String, dynamic>();
}
