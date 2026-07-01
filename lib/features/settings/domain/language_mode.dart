enum LanguageMode {
  system('system'),
  en('en'),
  fr('fr');

  const LanguageMode(this.wire);

  final String wire;

  static LanguageMode fromWire(String? value) =>
      values.firstWhere((mode) => mode.wire == value, orElse: () => system);
}
