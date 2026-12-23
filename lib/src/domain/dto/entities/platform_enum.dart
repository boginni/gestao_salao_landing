enum PlatformEnum {
  web('Web'),
  android('Android'),
  ios('iOS'),
  windows('Windows'),
  macos('macOS'),
  linux('Linux');

  const PlatformEnum(this.label);

  final String label;
}
