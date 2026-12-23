import 'dart:ui' show AppExitResponse;

import 'package:flutter/material.dart';
import 'package:app_design_system/app_design_system.dart';
import 'package:app_l10n/app_l10n.dart';

import 'controllers/app_controller.dart';
import 'extensions/appearance_settings_extensions.dart';
import 'extensions/theme_data_extensions.dart';

class AppWidget extends StatefulWidget {
  const AppWidget({
    super.key,
    required this.controller,
    this.seedColor = const Color(0xFF6750A4),
  });

  final AppController controller;

  /// The seed of [ColorScheme.fromSeed]: Material's default purple, as in the app.
  final Color seedColor;

  @override
  State<AppWidget> createState() => _AppWidgetState();
}

class _AppWidgetState extends State<AppWidget> {
  late final AppLifecycleListener lifecycle;

  @override
  void initState() {
    super.initState();
    lifecycle = AppLifecycleListener(
      onHide: widget.controller.saveSettings,
      onExitRequested: onExitRequested,
    );
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        init();
      },
    );
  }

  void init() {}

  Future<AppExitResponse> onExitRequested() async {
    await widget.controller.saveSettings();

    return AppExitResponse.exit;
  }

  @override
  void dispose() {
    lifecycle.dispose();
    super.dispose();
  }

  ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: widget.seedColor),
  ).withAppTheme();

  ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: widget.seedColor,
      brightness: Brightness.dark,
    ),
  ).withAppTheme();

  @override
  Widget build(BuildContext context) {
    final settings = widget.controller.settings;

    return StreamBuilder(
      stream: settings.changes,
      builder: (context, snapshot) {
        return MaterialApp.router(
          onGenerateTitle: (context) {
            return context.l10n.gestao_salao;
          },
          debugShowCheckedModeBanner: false,
          locale: settings.locale,
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: settings.themeMode,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          routerConfig: widget.controller.appRoutes.routes,
          builder: (context, child) {
            return ThemeRegistryWidget(
              lightTheme: lightTheme,
              darkTheme: darkTheme,
              child: child ?? const Offstage(),
            );
          },
        );
      },
    );
  }
}
