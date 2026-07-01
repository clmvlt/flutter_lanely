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

  bool get isDev => this == Flavor.dev;
  bool get isProd => this == Flavor.prod;
}
