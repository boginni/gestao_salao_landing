import 'package:app_l10n/app_l10n.dart';
import 'package:gestao_salao_landing/src/ui/landing/controllers/landing_controller.dart';
import 'package:gestao_salao_landing/src/ui/landing/controllers/landing_store.dart';
import 'package:gestao_salao_landing/src/ui/landing/pages/landing_page.dart';
import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:feature_settings/feature_settings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart' hide TestFailure;
import 'package:mocktail/mocktail.dart';

import '../../../fakes/fake_repositories.dart';
import '../../../fixtures/landing_fixture.dart';

void main() {
  late MockDeviceRuntimeRepository runtimeRepository;

  Future<void> pumpPage(
    WidgetTester tester, {
    String? webUrl,
    Size size = const Size(1280, 900),
  }) async {
    final repository = MockLandingRepository();
    final landing = Result.success(landingFixture(webUrl: webUrl));
    runtimeRepository = MockDeviceRuntimeRepository();
    when(
      () => repository.getBundledLanding(any()),
    ).thenAnswer((_) async => landing);
    when(
      () => repository.getLatestLanding(any()),
    ).thenAnswer((_) async => landing);
    when(
      () => runtimeRepository.openUrl(any()),
    ).thenAnswer((_) async => const Result.success());

    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: LandingPage(
          controller: LandingController(
            repository,
            runtimeRepository,
            Settings(
              InMemorySettingsDatasource(),
              plugins: const [AppearanceSettings()],
            ),
            store: LandingStore(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('given the web app is published '
      'when its button is pressed '
      'then it opens the web app', (tester) async {
    await pumpPage(tester, webUrl: 'https://example.com/web');

    await tester.tap(find.text('See where it runs'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open in the browser'));
    await tester.pump();

    verify(
      () => runtimeRepository.openUrl('https://example.com/web'),
    ).called(1);
  });

  testWidgets('given no platform is ready yet '
      'when the main button is pressed '
      'then it goes to the platforms, all coming soon', (tester) async {
    await pumpPage(tester);

    await tester.tap(find.text('See where it runs'));
    await tester.pumpAndSettle();

    expect(find.text('Coming soon').hitTestable(), findsNWidgets(2));
    verifyNever(() => runtimeRepository.openUrl(any()));
  });

  testWidgets('given a phone '
      'when the page opens '
      'then everything fits its width', (tester) async {
    await pumpPage(tester, size: const Size(360, 740));

    expect(tester.takeException(), isNull);
    expect(find.text('Hero'), findsOneWidget);
  });
}
