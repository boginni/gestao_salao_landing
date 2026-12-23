import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../app/extensions/context_extensions.dart';
import 'landing_schedule_preview_widget.dart';

class LandingHeroComponent extends StatelessWidget {
  const LandingHeroComponent({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onInstallPressed,
    this.largeTitleMinWidth = 720,
  });

  final String title;
  final String subtitle;
  final VoidCallback onInstallPressed;
  final double largeTitleMinWidth;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final hasLargeTitle = context.width >= largeTitleMinWidth;

    final titleStyle = hasLargeTitle
        ? textTheme.displayMedium
        : textTheme.headlineLarge;

    return Column(
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: titleStyle?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 16),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Text(
            subtitle,
            textAlign: TextAlign.center,
            style: textTheme.titleMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
              height: 1.6,
            ),
          ),
        ),
        const SizedBox(height: 32),
        FilledButton.icon(
          onPressed: onInstallPressed,
          icon: const Icon(Icons.arrow_downward),
          label: Text(context.l10n.see_where_it_runs),
        ),
        const SizedBox(height: 56),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: const LandingSchedulePreviewWidget(),
        ),
      ],
    );
  }
}
