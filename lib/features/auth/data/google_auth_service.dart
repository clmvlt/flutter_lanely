import 'dart:io';

import 'package:google_sign_in/google_sign_in.dart';

class GoogleSignInCancelled implements Exception {
  const GoogleSignInCancelled();
}

class GoogleSignInFailed implements Exception {
  const GoogleSignInFailed();
}

class GoogleAuthService {
  GoogleAuthService({required String serverClientId, String? iosClientId})
    : _requiresClientId = Platform.isIOS || Platform.isMacOS,
      _clientId = iosClientId,
      _googleSignIn = GoogleSignIn(
        clientId: (Platform.isIOS || Platform.isMacOS) ? iosClientId : null,
        serverClientId: serverClientId,
        scopes: const ['email'],
      );

  final GoogleSignIn _googleSignIn;
  final bool _requiresClientId;
  final String? _clientId;

  Future<String> obtainIdToken() async {
    if (_requiresClientId && (_clientId == null || _clientId.isEmpty)) {
      throw const GoogleSignInFailed();
    }

    await _googleSignIn.signOut();

    final GoogleSignInAccount? account = await _googleSignIn.signIn();
    if (account == null) {
      throw const GoogleSignInCancelled();
    }

    final GoogleSignInAuthentication authentication =
        await account.authentication;
    final idToken = authentication.idToken;
    if (idToken == null || idToken.isEmpty) {
      throw const GoogleSignInFailed();
    }
    return idToken;
  }
}
