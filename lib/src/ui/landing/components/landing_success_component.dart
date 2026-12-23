import 'package:flutter/material.dart';

import '../../../domain/dto/entities/landing_entity.dart';
import '../../app/extensions/context_extensions.dart';
import 'landing_features_component.dart';
import 'landing_footer_component.dart';
import 'landing_hero_component.dart';
import 'landing_install_component.dart';
import 'landing_section_widget.dart';
import 'landing_showcase_component.dart';

class LandingSuccessComponent extends StatelessWidget {
  const LandingSuccessComponent({
    super.key,
    required this.landing,
    required this.scrollController,
    required this.featuresKey,
    required this.installKey,
    required this.onInstallPressed,
    required this.onUrlPressed,
  });

  final LandingEntity landing;
  final ScrollController scrollController;
  final GlobalKey featuresKey;
  final GlobalKey installKey;
  final VoidCallback onInstallPressed;
  final ValueChanged<String> onUrlPressed;

  @override
  Widget build(BuildContext context) {
    final texts = landing.texts;
    final releases = landing.releases;
    final alternateColor = context.colorScheme.surfaceContainerLow;

    return SelectionArea(
      child: SingleChildScrollView(
        controller: scrollController,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LandingSectionWidget(
              child: LandingHeroComponent(
                title: texts.heroTitle,
                subtitle: texts.heroSubtitle,
                onInstallPressed: onInstallPressed,
              ),
            ),

            for (var i = 0; i < texts.showcases.length; i++)
              LandingSectionWidget(
                color: i.isEven ? alternateColor : null,
                child: LandingShowcaseComponent(
                  showcase: texts.showcases[i],
                  isIllustrationFirst: i.isEven,
                ),
              ),

            LandingSectionWidget(
              key: featuresKey,
              color: texts.showcases.length.isEven ? alternateColor : null,
              child: LandingFeaturesComponent(
                title: texts.featuresTitle,
                features: texts.features,
              ),
            ),
            LandingSectionWidget(
              key: installKey,
              color: texts.showcases.length.isOdd ? alternateColor : null,
              child: LandingInstallComponent(
                title: texts.installTitle,
                description: texts.installDescription,
                releases: releases,
                onInstallPressed: onUrlPressed,
              ),
            ),
            LandingSectionWidget(
              color: alternateColor,
              verticalPadding: 24,
              child: LandingFooterComponent(
                text: texts.footer,
                onAuthorPressed: () => onUrlPressed(releases.authorUrl),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
