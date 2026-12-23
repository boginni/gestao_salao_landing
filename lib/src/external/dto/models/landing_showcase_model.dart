import '../../../domain/dto/entities/landing_showcase_entity.dart';
import 'landing_icon_model.dart';

class LandingShowcaseModel extends LandingShowcaseEntity {
  const LandingShowcaseModel({
    required super.icon,
    required super.title,
    required super.description,
  });

  factory LandingShowcaseModel.fromJson(Map<String, dynamic> json) {
    return LandingShowcaseModel(
      icon: LandingIconModel(json['icon']).toEntity(),
      title: json['title'],
      description: json['description'],
    );
  }
}
