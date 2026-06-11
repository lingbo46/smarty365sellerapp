enum AppFlavor { dev, staging, prod }

class AppEnvironment {
  const AppEnvironment({
    required this.flavor,
    required this.apiBaseUrl,
    this.useMockRepositories = true,
  });

  final AppFlavor flavor;
  final String apiBaseUrl;
  final bool useMockRepositories;

  static const current = AppEnvironment(
    flavor: AppFlavor.dev,
    apiBaseUrl: 'https://api-dev.smarty365.com/mobile/v1',
    useMockRepositories: true,
  );
}
