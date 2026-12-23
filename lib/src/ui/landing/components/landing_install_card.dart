import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/install_entity.dart';
import '../../../domain/dto/entities/platform_enum.dart';
import '../../app/extensions/context_extensions.dart';

class LandingInstallCard extends StatelessWidget {
  const LandingInstallCard({
    super.key,
    required this.install,
    required this.onInstallPressed,
  });

  final InstallEntity install;
  final ValueChanged<String> onInstallPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final platform = install.platform;
    final url = install.url;

    final icon = switch (platform) {
      PlatformEnum.web => Icons.language,
      PlatformEnum.android => Icons.android,
      PlatformEnum.ios => Icons.phone_iphone,
      PlatformEnum.windows => Icons.desktop_windows_outlined,
      PlatformEnum.macos => Icons.laptop_mac,
      PlatformEnum.linux => Icons.computer,
    };

    final buttonText = switch (platform) {
      _ when url == null => l10n.coming_soon,
      PlatformEnum.web => l10n.open_in_the_browser,
      _ => l10n.download,
    };

    return Card.outlined(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          spacing: 16,
          children: [
            Icon(icon, size: 40, color: colorScheme.primary),
            Text(platform.label, style: context.textTheme.titleLarge),
            FilledButton(
              onPressed: url == null ? null : () => onInstallPressed(url),
              child: Text(buttonText),
            ),
          ],
        ),
      ),
    );
  }
}
