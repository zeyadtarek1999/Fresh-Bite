import 'dart:developer';
import 'package:freshBakes/features/profile/data/data_sources/profile_remote_data_source.dart';
import 'package:freshBakes/features/profile/domain/entities/terms_entity.dart';
import 'package:freshBakes/features/profile/domain/repositories/profile_repository.dart';
import 'package:freshBakes/features/profile/domain/entities/profile_entity.dart'; // Import ProfileEntity

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource profileRemoteDataSource;

  ProfileRepositoryImpl({required this.profileRemoteDataSource});

  @override
  Future<ProfileEntity> getProfile() async {
    try {
      log('[Repository] Fetching profile data');
      final profileModel = await profileRemoteDataSource.getProfile();
      return profileModel.toEntity();
    } catch (e, stack) {
      log('[Repository Error] Failed to fetch profile: $e\n$stack');
      rethrow;
    }
  }

  @override
  Future<String> logOut() async {
    try {
      log('[Repository] Logging out');
      final message = await profileRemoteDataSource.logOut();
      return message;
    } catch (e, stack) {
      log('[Repository Error] Failed to log out: $e\n$stack');
      rethrow;
    }
  }

  @override
  Future<void> updateProfile(Map<String, dynamic> updatedData) async {
    try {
      log('[Repository] Updating profile');
      await profileRemoteDataSource.updateProfile(updatedData);
    } catch (e, stack) {
      log('[Repository Error] Failed to update profile: $e\n$stack');
      rethrow;
    }
  }

  @override
  Future<void> changePassword(Map<String, dynamic> passwordData) async {
    try {
      log('[Repository] Changing password');
      await profileRemoteDataSource.changePassword(passwordData);
    } catch (e, stack) {
      log('[Repository Error] Failed to change password: $e\n$stack');
      rethrow;
    }
  }
  @override
  Future<TermsEntity> getTermsAndConditions(String locale) async {
    try {
      log('[Repository] Fetching terms & conditions');
      final termsModel = await profileRemoteDataSource.getTermsAndConditions(locale);
      return termsModel;
    } catch (e, stack) {
      log('[Repository Error] Failed to fetch terms: $e\n$stack');
      rethrow;
    }
  }

}
