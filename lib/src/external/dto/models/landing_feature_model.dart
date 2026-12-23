import '../../../domain/dto/entities/landing_feature_entity.dart';
import 'landing_icon_model.dart';

class LandingFeatureModel extends LandingFeatureEntity {
  const LandingFeatureModel({
    required super.icon,
    required super.title,
    required super.description,
  });

  factory LandingFeatureModel.fromJson(Map<String, dynamic> json) {
    return LandingFeatureModel(
      icon: LandingIconModel(json['icon']).toEntity(),
      title: json['title'],
      description: json['description'],
    );
  }
}
