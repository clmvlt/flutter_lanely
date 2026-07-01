enum SubjectType {
  profile('PROFILE'),
  driver('DRIVER');

  const SubjectType(this.wire);

  final String wire;

  static SubjectType fromWire(String? value) =>
      values.firstWhere((e) => e.wire == value, orElse: () => profile);
}
