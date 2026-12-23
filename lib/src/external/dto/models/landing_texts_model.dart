import '../../../domain/dto/entities/landing_texts_entity.dart';
import 'landing_feature_model.dart';
import 'landing_showcase_model.dart';

class LandingTextsModel extends LandingTextsEntity {
  const LandingTextsModel({
    required super.heroTitle,
    required super.heroSubtitle,
    required super.showcases,
    required super.featuresTitle,
    required super.features,
    required super.installTitle,
    required super.installDescription,
    required super.footer,
  });

  factory LandingTextsModel.fromJson(Map<String, dynamic> json) {
    final hero = json['hero'];
    final features = json['features'];
    final install = json['install'];

    return LandingTextsModel(
      heroTitle: hero['title'],
      heroSubtitle: hero['subtitle'],
      showcases: [
        for (final showcase in json['showcases'] as List)
          LandingShowcaseModel.fromJson(showcase),
      ],
      featuresTitle: features['title'],
      features: [
        for (final feature in features['items'] as List)
          LandingFeatureModel.fromJson(feature),
      ],
      installTitle: install['title'],
      installDescription: install['description'],
      footer: json['footer'],
    );
  }
}
