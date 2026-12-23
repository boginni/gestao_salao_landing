import 'landing_icon_enum.dart';

class LandingShowcaseEntity {
  const LandingShowcaseEntity({
    required this.icon,
    required this.title,
    required this.description,
  });

  final LandingIconEnum icon;
  final String title;
  final String description;
}
