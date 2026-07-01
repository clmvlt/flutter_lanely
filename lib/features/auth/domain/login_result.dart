import 'package:lanely/features/auth/domain/auth_tokens.dart';
import 'package:lanely/features/auth/domain/subject_type.dart';

class LoginResult {
  const LoginResult({
    required this.tokens,
    required this.profileId,
    required this.companyId,
    required this.username,
    required this.subjectType,
  });

  final AuthTokens tokens;
  final String profileId;
  final String companyId;
  final String username;
  final SubjectType subjectType;

  factory LoginResult.fromJson(Map<String, dynamic> json) => LoginResult(
    tokens: AuthTokens.fromJson(
      (json['tokens'] as Map).cast<String, dynamic>(),
    ),
    profileId: (json['profileId'] ?? '').toString(),
    companyId: (json['companyId'] ?? '').toString(),
    username: (json['username'] ?? '').toString(),
    subjectType: SubjectType.fromWire(json['subjectType']?.toString()),
  );
}
