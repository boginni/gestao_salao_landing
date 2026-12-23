import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../app/extensions/context_extensions.dart';

class LandingFooterComponent extends StatelessWidget {
  const LandingFooterComponent({
    super.key,
    required this.text,
    required this.onAuthorPressed,
  });

  final String text;
  final VoidCallback onAuthorPressed;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 16,
      children: [
        Text(text, style: context.textTheme.bodyMedium),
        TextButton(
          onPressed: onAuthorPressed,
          child: Text(context.l10n.visit_the_author_s_site),
        ),
      ],
    );
  }
}
