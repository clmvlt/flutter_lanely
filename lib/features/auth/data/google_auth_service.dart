import 'package:google_sign_in/google_sign_in.dart';

class GoogleSignInCancelled implements Exception {
  const GoogleSignInCancelled();
}

class GoogleSignInFailed implements Exception {
  const GoogleSignInFailed();
}

class GoogleAuthService {
  GoogleAuthService({required String serverClientId})
    : _googleSignIn = GoogleSignIn(
        serverClientId: serverClientId,
        scopes: const ['email'],
      );

  final GoogleSignIn _googleSignIn;

  Future<String> obtainIdToken() async {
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
