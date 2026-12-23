import 'landing_preview_tone_enum.dart';

/// A schedule drawing's block, its [start] and [length] fractions of the day.
class LandingPreviewAppointmentEntity {
  const LandingPreviewAppointmentEntity({
    required this.start,
    required this.length,
    required this.tone,
  }) : assert(start >= 0 && start + length <= 1, 'Fractions of the day');

  final double start;
  final double length;
  final LandingPreviewToneEnum tone;
}
