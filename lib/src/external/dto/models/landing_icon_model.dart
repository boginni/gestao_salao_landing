import '../../../domain/dto/entities/landing_icon_enum.dart';

class LandingIconModel {
  const LandingIconModel(this.name);

  final Object? name;

  /// Returns the icon named, or [LandingIconEnum.other] for one this page doesn't know.
  LandingIconEnum toEntity() {
    return switch (name) {
      'invoice' => LandingIconEnum.invoice,
      'audit' => LandingIconEnum.audit,
      'salons' => LandingIconEnum.salons,
      'screens' => LandingIconEnum.screens,
      'languages' => LandingIconEnum.languages,
      'dashboard' => LandingIconEnum.dashboard,
      'schedule' => LandingIconEnum.schedule,
      'clients' => LandingIconEnum.clients,
      'services' => LandingIconEnum.services,
      'products' => LandingIconEnum.products,
      'workers' => LandingIconEnum.workers,
      'admin' => LandingIconEnum.admin,
      _ => LandingIconEnum.other,
    };
  }
}
