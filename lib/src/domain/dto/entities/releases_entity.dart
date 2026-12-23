import 'install_entity.dart';

class ReleasesEntity {
  const ReleasesEntity({
    required this.version,
    required this.authorUrl,
    required this.installs,
  });

  final String version;
  final String authorUrl;
  final List<InstallEntity> installs;
}
