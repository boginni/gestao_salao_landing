import 'package:flutter/material.dart';

import '../../../domain/dto/entities/landing_icon_enum.dart';

class LandingIconWidget extends StatelessWidget {
  const LandingIconWidget({
    super.key,
    required this.icon,
    required this.size,
    required this.color,
  });

  final LandingIconEnum icon;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final iconData = switch (icon) {
      LandingIconEnum.invoice => Icons.receipt_long_outlined,
      LandingIconEnum.audit => Icons.manage_search,
      LandingIconEnum.salons => Icons.storefront_outlined,
      LandingIconEnum.screens => Icons.devices_outlined,
      LandingIconEnum.languages => Icons.translate,
      LandingIconEnum.dashboard => Icons.space_dashboard_outlined,
      LandingIconEnum.schedule => Icons.calendar_month_outlined,
      LandingIconEnum.clients => Icons.people_outline,
      LandingIconEnum.services => Icons.content_cut_outlined,
      LandingIconEnum.products => Icons.inventory_2_outlined,
      LandingIconEnum.workers => Icons.badge_outlined,
      LandingIconEnum.admin => Icons.admin_panel_settings_outlined,
      LandingIconEnum.other => Icons.auto_awesome_outlined,
    };

    return Icon(iconData, size: size, color: color);
  }
}
