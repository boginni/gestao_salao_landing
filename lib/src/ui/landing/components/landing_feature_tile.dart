import 'package:flutter/material.dart';

import '../../../domain/dto/entities/landing_feature_entity.dart';
import '../../app/extensions/context_extensions.dart';
import 'landing_icon_widget.dart';

class LandingFeatureTile extends StatelessWidget {
  const LandingFeatureTile({super.key, required this.feature});

  final LandingFeatureEntity feature;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          LandingIconWidget(
            icon: feature.icon,
            size: 32,
            color: colorScheme.primary,
          ),
          Text(feature.title, style: context.textTheme.titleLarge),
          Text(
            feature.description,
            style: context.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
