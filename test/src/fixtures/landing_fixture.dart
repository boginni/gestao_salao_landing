import 'package:gestao_salao_landing/src/domain/dto/entities/platform_enum.dart';
import 'package:gestao_salao_landing/src/domain/dto/entities/install_entity.dart';
import 'package:gestao_salao_landing/src/domain/dto/entities/landing_entity.dart';
import 'package:gestao_salao_landing/src/domain/dto/entities/landing_feature_entity.dart';
import 'package:gestao_salao_landing/src/domain/dto/entities/landing_icon_enum.dart';
import 'package:gestao_salao_landing/src/domain/dto/entities/landing_showcase_entity.dart';
import 'package:gestao_salao_landing/src/domain/dto/entities/landing_texts_entity.dart';
import 'package:gestao_salao_landing/src/domain/dto/entities/releases_entity.dart';

LandingEntity landingFixture({String heroTitle = 'Hero', String? webUrl}) {
  return LandingEntity(
    texts: LandingTextsEntity(
      heroTitle: heroTitle,
      heroSubtitle: 'Subtitle',
      showcases: const [
        LandingShowcaseEntity(
          icon: LandingIconEnum.invoice,
          title: 'Showcase',
          description: 'Showcase description',
        ),
      ],
      featuresTitle: 'All features',
      features: const [
        LandingFeatureEntity(
          icon: LandingIconEnum.schedule,
          title: 'Feature',
          description: 'Feature description',
        ),
      ],
      installTitle: 'Install',
      installDescription: 'Install description',
      footer: 'Footer',
    ),
    releases: ReleasesEntity(
      version: '0.1.0',
      authorUrl: 'https://example.com/author',
      installs: [
        InstallEntity(platform: PlatformEnum.web, url: webUrl),
        const InstallEntity(platform: PlatformEnum.android),
      ],
    ),
  );
}
