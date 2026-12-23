import 'platform_enum.dart';

class InstallEntity {
  const InstallEntity({required this.platform, this.url});

  final PlatformEnum platform;

  /// The address of [platform]'s store page, null until the app is there.
  final String? url;
}
