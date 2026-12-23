import '../../../domain/dto/entities/install_entity.dart';
import '../../../domain/dto/entities/platform_enum.dart';

class InstallModel extends InstallEntity {
  const InstallModel({required super.platform, super.url});

  factory InstallModel.fromJson(Map<String, dynamic> json) {
    return InstallModel(
      platform: PlatformEnum.values.byName(json['platform']),
      url: json['url'],
    );
  }
}
