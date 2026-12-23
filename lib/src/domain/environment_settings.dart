class EnvironmentSettings {
  const EnvironmentSettings({
    this.baseUrl = const String.fromEnvironment(
      'BASE_URL',
      defaultValue:
          'https://raw.githubusercontent.com/boginni/gestao_salao_landing/refs/heads/main',
    ),
    this.isProduction = const bool.fromEnvironment('IS_PRODUCTION'),
    this.usesLocalFiles = const bool.fromEnvironment('USES_LOCAL_FILES'),
  });

  final String baseUrl;
  final bool isProduction;

  /// Whether the page reads only its built files, never [baseUrl].
  final bool usesLocalFiles;
}
