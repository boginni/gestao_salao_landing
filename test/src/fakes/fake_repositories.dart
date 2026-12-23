import 'package:gestao_salao_landing/src/domain/repositories/device_runtime_repository.dart';
import 'package:gestao_salao_landing/src/domain/repositories/landing_repository.dart';
import 'package:mocktail/mocktail.dart';

class MockLandingRepository extends Mock implements LandingRepository {}

class MockDeviceRuntimeRepository extends Mock
    implements DeviceRuntimeRepository {}
