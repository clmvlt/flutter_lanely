enum Flavor {
  dev,
  beta,
  demo,
  prod;

  static Flavor fromName(String name) {
    return Flavor.values.firstWhere(
      (flavor) => flavor.name == name,
      orElse: () => Flavor.dev,
    );
  }

  static Flavor? fromNameOrNull(String? name) {
    if (name == null) return null;
    for (final flavor in Flavor.values) {
      if (flavor.name == name) return flavor;
    }
    return null;
  }

  bool get isDev => this == Flavor.dev;
  bool get isProd => this == Flavor.prod;

  String get label {
    switch (this) {
      case Flavor.dev:
        return 'Dev';
      case Flavor.beta:
        return 'Beta';
      case Flavor.demo:
        return 'Demo';
      case Flavor.prod:
        return 'Prod';
    }
  }
}
