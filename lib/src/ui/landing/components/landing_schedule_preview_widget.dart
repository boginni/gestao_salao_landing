import 'package:flutter/material.dart';

import '../../app/extensions/context_extensions.dart';
import '../entities/landing_preview_appointment_entity.dart';
import '../entities/landing_preview_tone_enum.dart';
import 'landing_preview_column_widget.dart';

/// A drawing of a salon's day, one [LandingPreviewColumnWidget] per worker.
class LandingSchedulePreviewWidget extends StatelessWidget {
  const LandingSchedulePreviewWidget({
    super.key,
    this.height = 340,
    this.columns = const [
      [
        LandingPreviewAppointmentEntity(
          start: 0,
          length: 0.25,
          tone: LandingPreviewToneEnum.primary,
        ),
        LandingPreviewAppointmentEntity(
          start: 0.375,
          length: 0.375,
          tone: LandingPreviewToneEnum.tertiary,
        ),
      ],
      [
        LandingPreviewAppointmentEntity(
          start: 0.125,
          length: 0.25,
          tone: LandingPreviewToneEnum.secondary,
        ),
        LandingPreviewAppointmentEntity(
          start: 0.5,
          length: 0.125,
          tone: LandingPreviewToneEnum.primary,
        ),
        LandingPreviewAppointmentEntity(
          start: 0.75,
          length: 0.25,
          tone: LandingPreviewToneEnum.secondary,
        ),
      ],
      [
        LandingPreviewAppointmentEntity(
          start: 0,
          length: 0.5,
          tone: LandingPreviewToneEnum.tertiary,
        ),
        LandingPreviewAppointmentEntity(
          start: 0.625,
          length: 0.25,
          tone: LandingPreviewToneEnum.primary,
        ),
      ],
      [
        LandingPreviewAppointmentEntity(
          start: 0.25,
          length: 0.25,
          tone: LandingPreviewToneEnum.primary,
        ),
        LandingPreviewAppointmentEntity(
          start: 0.625,
          length: 0.375,
          tone: LandingPreviewToneEnum.secondary,
        ),
      ],
    ],
  });

  final double height;
  final List<List<LandingPreviewAppointmentEntity>> columns;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return SizedBox(
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainer,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: colorScheme.outlineVariant),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 12,
            children: [
              for (final appointments in columns)
                Expanded(
                  child: LandingPreviewColumnWidget(
                    appointments: appointments,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
