import 'landing_feature_entity.dart';
import 'landing_showcase_entity.dart';

class LandingTextsEntity {
  const LandingTextsEntity({
    required this.heroTitle,
    required this.heroSubtitle,
    required this.showcases,
    required this.featuresTitle,
    required this.features,
    required this.installTitle,
    required this.installDescription,
    required this.footer,
  });

  final String heroTitle;
  final String heroSubtitle;
  final List<LandingShowcaseEntity> showcases;
  final String featuresTitle;
  final List<LandingFeatureEntity> features;
  final String installTitle;
  final String installDescription;
  final String footer;
}
