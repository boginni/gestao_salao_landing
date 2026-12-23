import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../dto/entities/landing_entity.dart';

abstract interface class LandingRepository {
  /// Returns the [LandingEntity] built into the page, ready even offline.
  Future<Result<LandingEntity>> getBundledLanding(String languageCode);

  /// Returns the [LandingEntity] in the GitHub repository now.
  Future<Result<LandingEntity>> getLatestLanding(String languageCode);
}
