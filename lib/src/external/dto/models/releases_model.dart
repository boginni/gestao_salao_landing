import '../../../domain/dto/entities/platform_enum.dart';
import '../../../domain/dto/entities/releases_entity.dart';
import 'install_model.dart';

class ReleasesModel extends ReleasesEntity {
  const ReleasesModel({
    required super.version,
    required super.authorUrl,
    required super.installs,
  });

  factory ReleasesModel.fromJson(Map<String, dynamic> json) {
    final knownPlatforms = PlatformEnum.values.asNameMap();
    final installsOnKnownPlatforms = (json['installs'] as List).where(
      (install) => knownPlatforms.containsKey(install['platform']),
    );

    return ReleasesModel(
      version: json['version'],
      authorUrl: json['author_url'],
      installs: [
        for (final install in installsOnKnownPlatforms)
          InstallModel.fromJson(install),
      ],
    );
  }
}
