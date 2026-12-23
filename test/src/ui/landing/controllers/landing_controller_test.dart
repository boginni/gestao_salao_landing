import 'dart:async';

import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:feature_settings/feature_settings.dart';
import 'package:flutter_test/flutter_test.dart' hide TestFailure;
import 'package:mocktail/mocktail.dart';
import 'package:gestao_salao_landing/src/domain/dto/entities/landing_entity.dart';
import 'package:gestao_salao_landing/src/ui/landing/controllers/landing_controller.dart';
import 'package:gestao_salao_landing/src/ui/landing/controllers/landing_store.dart';

import '../../../fakes/fake_repositories.dart';
import '../../../fixtures/landing_fixture.dart';

void main() {
  late MockLandingRepository repository;
  late MockDeviceRuntimeRepository runtimeRepository;
  late Settings settings;
  late LandingStore store;
  late LandingController controller;

  String heroTitle() =>
      (store.state as LandingStoreSuccessState).landing.texts.heroTitle;

  setUp(() {
    repository = MockLandingRepository();
    runtimeRepository = MockDeviceRuntimeRepository();
    settings = Settings(
      InMemorySettingsDatasource(),
      plugins: const [AppearanceSettings()],
    );
    store = LandingStore();
    controller = LandingController(
      repository,
      runtimeRepository,
      settings,
      store: store,
    );

    when(() => repository.getBundledLanding(any())).thenAnswer(
      (call) async => Result.success(
        landingFixture(heroTitle: 'bundled ${call.positionalArguments.single}'),
      ),
    );
    when(() => repository.getLatestLanding(any())).thenAnswer(
      (call) async => Result.success(
        landingFixture(heroTitle: 'latest ${call.positionalArguments.single}'),
      ),
    );
  });

  test('given GitHub in reach '
      'when the page opens '
      'then it shows the built texts, then the latest', () async {
    final titles = <String>[];
    store.addListener(() {
      if (store.state is LandingStoreSuccessState) {
        titles.add(heroTitle());
      }
    });

    await controller.init('en');

    expect(titles, ['bundled en', 'latest en']);
  });

  test('given GitHub out of reach '
      'when the page opens '
      'then the built texts stay and the failure is reported', () async {
    when(
      () => repository.getLatestLanding(any()),
    ).thenAnswer((_) async => const Result.failure(TestFailure()));

    await expectLater(controller.init('en'), throwsA(isA<TestFailure>()));

    expect(heroTitle(), 'bundled en');
  });

  test('given no texts at all '
      'when the page opens '
      'then it is a failure', () async {
    when(
      () => repository.getBundledLanding(any()),
    ).thenAnswer((_) async => const Result.failure(TestFailure()));

    await expectLater(controller.init('en'), throwsA(isA<TestFailure>()));

    expect(store.state, isA<LandingStoreFailureState>());
  });

  test('given the latest English texts still on their way '
      'when the language changes to Portuguese '
      'then the Portuguese ones stay, and the choice is kept', () async {
    final slowEnglish = Completer<Result<LandingEntity>>();
    when(
      () => repository.getLatestLanding('en'),
    ).thenAnswer((_) => slowEnglish.future);

    final opening = controller.init('en');
    await pumpEventQueue();
    await controller.changeLanguage('pt');
    slowEnglish.complete(Result.success(landingFixture(heroTitle: 'too late')));
    await opening;

    expect(heroTitle(), 'latest pt');
    expect(settings.get(AppearanceSettings.language), 'pt');
  });
}
