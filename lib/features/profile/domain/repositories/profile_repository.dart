import 'package:freshBakes/features/profile/domain/entities/profile_entity.dart';
import 'package:freshBakes/features/profile/domain/entities/terms_entity.dart';

abstract class ProfileRepository {
  Future<ProfileEntity> getProfile();
  Future<String> logOut();
  Future<void> updateProfile(Map<String, dynamic> updatedData);
  Future<void> changePassword(Map<String, dynamic> passwordData);

  Future<TermsEntity> getTermsAndConditions(String locale);

}
