import 'package:bakeHouse/features/on_boarding/domain/entities/setting_entity.dart';

abstract class OnboardingRepository {
  Future<SettingsEntity> getSettingData();
}
