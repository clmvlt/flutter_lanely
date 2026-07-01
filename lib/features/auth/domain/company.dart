class Company {
  const Company({
    required this.id,
    required this.name,
    required this.publicCode,
    this.profileImageUrl,
  });

  final String id;
  final String name;
  final String publicCode;
  final String? profileImageUrl;

  factory Company.fromJson(Map<String, dynamic> json) => Company(
    id: (json['id'] ?? '').toString(),
    name: (json['name'] ?? '').toString(),
    publicCode: (json['publicCode'] ?? '').toString(),
    profileImageUrl: json['profileImageUrl'] as String?,
  );
}
