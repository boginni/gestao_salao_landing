import 'package:flutter/material.dart';

import '../../../domain/dto/entities/landing_icon_enum.dart';
import '../../app/extensions/context_extensions.dart';
import 'landing_icon_widget.dart';

class LandingShowcaseIllustrationWidget extends StatelessWidget {
  const LandingShowcaseIllustrationWidget({super.key, required this.icon});

  final LandingIconEnum icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return AspectRatio(
      aspectRatio: 16 / 10,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              colorScheme.primaryContainer,
              colorScheme.tertiaryContainer,
            ],
          ),
        ),
        child: Center(
          child: LandingIconWidget(
            icon: icon,
            size: 96,
            color: colorScheme.onPrimaryContainer,
          ),
        ),
      ),
    );
  }
}
