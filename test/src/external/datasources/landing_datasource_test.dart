import 'package:app_l10n/app_l10n.dart';
import 'package:gestao_salao_landing/src/domain/dto/entities/landing_icon_enum.dart';
import 'package:gestao_salao_landing/src/external/datasources/bundled_repository_files_datasource.dart';
import 'package:gestao_salao_landing/src/external/datasources/landing_datasource.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final datasource = LandingDatasource(
    BundledRepositoryFilesDatasource(rootBundle),
  );

  test('given every language of the page '
      'when its texts are read '
      'then they have the same sections as the English ones', () async {
    final english = await datasource.getTexts('en');

    for (final locale in AppLocalizations.supportedLocales) {
      final texts = await datasource.getTexts(locale.languageCode);

      expect(
        texts.showcases.map((showcase) => showcase.icon),
        english.showcases.map((showcase) => showcase.icon),
        reason: locale.languageCode,
      );
      expect(
        texts.features.map((feature) => feature.icon),
        english.features.map((feature) => feature.icon),
        reason: locale.languageCode,
      );
      expect(
        [
          ...texts.showcases.map((showcase) => showcase.icon),
          ...texts.features.map((feature) => feature.icon),
        ],
        isNot(contains(LandingIconEnum.other)),
        reason: locale.languageCode,
      );
    }
  });

  test('given github_files/releases.json '
      'when it is read '
      'then every link is a valid https address', () async {
    final releases = await datasource.getReleases();

    expect(releases.installs, isNotEmpty);
    expect(Uri.parse(releases.authorUrl).scheme, 'https');

    for (final install in releases.installs) {
      final url = install.url;

      if (url != null) {
        expect(Uri.parse(url).scheme, 'https');
      }
    }
  });
}
