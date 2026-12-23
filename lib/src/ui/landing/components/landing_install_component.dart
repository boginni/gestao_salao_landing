import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/releases_entity.dart';
import '../../app/extensions/context_extensions.dart';
import 'landing_grid_widget.dart';
import 'landing_install_card.dart';

class LandingInstallComponent extends StatelessWidget {
  const LandingInstallComponent({
    super.key,
    required this.title,
    required this.description,
    required this.releases,
    required this.onInstallPressed,
  });

  final String title;
  final String description;
  final ReleasesEntity releases;
  final ValueChanged<String> onInstallPressed;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    final mutedStyle = textTheme.bodyLarge?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
      height: 1.6,
    );

    return Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Text(
            description,
            textAlign: TextAlign.center,
            style: mutedStyle,
          ),
        ),
        Text(
          context.l10n.version_x(releases.version),
          textAlign: TextAlign.center,
          style: mutedStyle,
        ),
        const SizedBox(height: 40),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: LandingGridWidget(
            maxColumns: 3,
            children: [
              for (final install in releases.installs)
                LandingInstallCard(
                  install: install,
                  onInstallPressed: onInstallPressed,
                ),
            ],
          ),
        ),
      ],
    );
  }
}
