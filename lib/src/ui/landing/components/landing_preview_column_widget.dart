import 'package:flutter/material.dart';

import '../../app/extensions/context_extensions.dart';
import '../entities/landing_preview_appointment_entity.dart';
import '../entities/landing_preview_tone_enum.dart';

class LandingPreviewColumnWidget extends StatelessWidget {
  const LandingPreviewColumnWidget({
    super.key,
    required this.appointments,
    this.blockGap = 4,
  });

  final List<LandingPreviewAppointmentEntity> appointments;
  final double blockGap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return Column(
      spacing: 12,
      children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: colorScheme.secondaryContainer,
          child: Icon(
            Icons.person_outline,
            size: 20,
            color: colorScheme.onSecondaryContainer,
          ),
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final height = constraints.maxHeight;

              return Stack(
                children: [
                  for (final appointment in appointments)
                    Positioned(
                      left: 0,
                      right: 0,
                      top: appointment.start * height,
                      height: appointment.length * height - blockGap,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: switch (appointment.tone) {
                            LandingPreviewToneEnum.primary =>
                              colorScheme.primaryContainer,
                            LandingPreviewToneEnum.secondary =>
                              colorScheme.secondaryContainer,
                            LandingPreviewToneEnum.tertiary =>
                              colorScheme.tertiaryContainer,
                          },
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
