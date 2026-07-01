class CurrentUser {
  const CurrentUser({required this.type, this.profile});

  final String type;
  final ProfileIdentity? profile;

  bool get isProfile => type == 'PROFILE';

  factory CurrentUser.fromJson(Map<String, dynamic> json) => CurrentUser(
    type: (json['type'] ?? '').toString(),
    profile: json['profile'] is Map
        ? ProfileIdentity.fromJson(
            (json['profile'] as Map).cast<String, dynamic>(),
          )
        : null,
  );
}

class ProfileIdentity {
  const ProfileIdentity({
    required this.id,
    required this.username,
    required this.active,
    required this.companyId,
    this.displayName,
    this.companyName,
  });

  final String id;
  final String username;
  final String? displayName;
  final bool active;
  final String companyId;
  final String? companyName;

  String get label => displayName?.isNotEmpty == true ? displayName! : username;

  factory ProfileIdentity.fromJson(Map<String, dynamic> json) =>
      ProfileIdentity(
        id: (json['id'] ?? '').toString(),
        username: (json['username'] ?? '').toString(),
        displayName: json['displayName'] as String?,
        active: json['active'] as bool? ?? true,
        companyId: (json['companyId'] ?? '').toString(),
        companyName: json['companyName'] as String?,
      );
}
