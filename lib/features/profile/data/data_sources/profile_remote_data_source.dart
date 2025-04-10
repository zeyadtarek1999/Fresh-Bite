import 'dart:developer';
import 'package:freshBakes/core/api/api_consumer.dart';
import 'package:freshBakes/features/profile/data/models/profile_model.dart';
import 'package:freshBakes/features/profile/data/models/terms_model.dart';
import '../../../../core/api/end_points.dart';

abstract class ProfileRemoteDataSource {
  Future<ProfileModel> getProfile();

  Future<String> logOut();

  Future<void> updateProfile(Map<String, dynamic> updatedData);

  Future<void> changePassword(Map<String, dynamic> passwordData);

  Future<TermsModel> getTermsAndConditions(String locale);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final ApiConsumer client;

  ProfileRemoteDataSourceImpl({required this.client});

  @override
  Future<ProfileModel> getProfile() async {
    try {
      log('[API] Fetching profile data');
      final response =
          await client.get('${EndPoints.baseUrl}${EndPoints.profile}');
      log('[API] Profile fetched successfully: $response');
      return ProfileModel.fromJson(response);
    } catch (e, stack) {
      log('[API Error] Failed to fetch profile: $e\n$stack');
      rethrow;
    }
  }

  @override
  Future<String> logOut() async {
    try {
      log('[API] Logging out');
      final response = await client.post(
        '${EndPoints.baseUrl}${EndPoints.logOut}',
        body: {},
      );
      log('[API] Successfully logged out: $response');
      return response['msg'];
    } catch (e, stack) {
      log('[API Error] Failed to log out: $e\n$stack');
      rethrow;
    }
  }

  @override
  Future<void> updateProfile(Map<String, dynamic> updatedData) async {
    try {
      log('[API] Updating profile with data: $updatedData');
      final response = await client.patch(
        '${EndPoints.baseUrl}${EndPoints.updateProfile}',
        body: updatedData,
      );
      log('[API] Profile updated successfully: $response');
    } catch (e, stack) {
      log('[API Error] Failed to update profile: $e\n$stack');
      rethrow;
    }
  }

  @override
  Future<void> changePassword(Map<String, dynamic> passwordData) async {
    try {
      log('[API] Changing password with data: $passwordData');
      final response = await client.patch(
        '${EndPoints.baseUrl}${EndPoints.changePassword}',
        body: passwordData,
      );
      log('[API] Password changed successfully: $response');
    } catch (e, stack) {
      log('[API Error] Failed to change password: $e\n$stack');
      rethrow;
    }
  }
  @override
  Future<TermsModel> getTermsAndConditions(String locale) async {
    try {
      log('[API] Fetching Terms & Conditions (locale: $locale)');
      final response = await client.get(
        '${EndPoints.baseUrl}${EndPoints.termsAndCondition}',
      );
      log('[API] Terms fetched successfully: $response');

      return TermsModel.fromJson(response, locale: locale);
    } catch (e, stack) {
      log('[API Error] Failed to fetch terms: $e\n$stack');
      rethrow;
    }
  }


}
