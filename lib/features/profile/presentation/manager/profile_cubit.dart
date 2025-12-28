import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:FreshBite/app.dart';
import 'package:FreshBite/config/routes/app_routes.dart';
import 'package:FreshBite/core/app_constants/local_cache_keys.dart';
import 'package:FreshBite/core/enum/alert_enum.dart';
import 'package:FreshBite/core/helpers/shared_prefrences.dart';
import 'package:FreshBite/core/services/alert_service.dart';
import 'package:FreshBite/features/profile/domain/entities/profile_entity.dart';
import 'package:FreshBite/features/profile/domain/entities/terms_entity.dart';
import 'package:FreshBite/features/profile/domain/use_cases/change_pass_uc.dart';
import 'package:FreshBite/features/profile/domain/use_cases/get_profile_uc.dart';
import 'package:FreshBite/features/profile/domain/use_cases/get_terms_and_condition_uc.dart';
import 'package:FreshBite/features/profile/domain/use_cases/log_out_uc.dart';
import 'package:FreshBite/features/profile/domain/use_cases/update_profile_uc.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';
import 'package:FreshBite/injection_container.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ChangePasswordUseCase changePasswordUseCase;
  final GetProfileUseCase getProfileUseCase;
  final LogOutUseCase logOutUseCase;
  final UpdateProfileUseCase updateProfileUseCase;
  final GetTermsAndConditionsUseCase getTermsAndConditionsUseCase;

  ProfileCubit({
    required this.getProfileUseCase,
    required this.logOutUseCase,
    required this.updateProfileUseCase,
    required this.changePasswordUseCase,
    required this.getTermsAndConditionsUseCase,
  }) : super(ProfileInitial());

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController currentPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;
  bool isNewPasswordVisible = false;
  final ImagePicker _picker = ImagePicker();
  File? _selectedImage;
  ProfileEntity? profileData;

  File? get selectedImage => _selectedImage;

  /// Check permissions and pick image from gallery


  Future<void> pickImageFromGallery() async {
    // Log when we start checking permission
    print("Checking photo permission...");

    PermissionStatus permissionStatus;

    // Check if permission is already granted
    if (await Permission.photos.isGranted) {
      permissionStatus = PermissionStatus.granted;
      print("Permission already granted.");
    } else {
      print("Permission not granted. Requesting permission...");
      permissionStatus = await Permission.photos.request();
    }

    // Log permission status
    if (permissionStatus.isGranted) {
      print("Permission granted.");

      // Emit loading state for image picking
      if (!isClosed) emit(ProfileImagePicking());

      try {
        print("Attempting to pick image from gallery...");
        final pickedFile = await _picker.pickImage(source: ImageSource.gallery);

        // Log the result of image picking
        if (pickedFile != null) {
          print("Image picked successfully: ${pickedFile.path}");
          _selectedImage = File(pickedFile.path);
          if (!isClosed) emit(ProfileImagePicked(_selectedImage!));
        } else {
          print("No image selected.");
          if (!isClosed) emit(ProfileImagePickError('No image selected.'));
        }
      } catch (e) {
        print("Error while picking image: $e");
        if (!isClosed) emit(ProfileImagePickError(e.toString()));
      }
    } else {
      print("Permission denied to access gallery.");

      if (!isClosed) emit(ProfileImagePickError('Permission denied to access gallery.'));
    }
  }

  /// Function to reset the image (clear the selected image)
  void clearSelectedImage() {
    _selectedImage = null;
    if (!isClosed) emit(ProfileImageCleared());
  }

  /// Toggle for password visibility
  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    if (!isClosed) emit(ProfilePasswordVisibilityChanged());
  }

  /// Toggle for confirm password visibility
  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible = !isConfirmPasswordVisible;
    if (!isClosed) emit(ProfilePasswordVisibilityChanged());
  }

  /// Toggle for new password visibility
  void toggleNewPasswordVisibility() {
    isNewPasswordVisible = !isNewPasswordVisible;
    if (!isClosed) emit(ProfilePasswordVisibilityChanged());
  }

  /// Logout function
  Future<void> logout(BuildContext context) async {
    if (!isClosed) emit(ProfileLoading());

    try {
      final logoutMessage = await logOutUseCase.execute();

      /// Clear user-related data from the cache
      final cache = getIt<CacheHelper>();
      await cache.removeData(key: AppLocalCacheKey.token);
      await cache.removeData(key: AppLocalCacheKey.role);
      await cache.removeData(key: AppLocalCacheKey.userId);

      print(logoutMessage);

      if (!isClosed) emit(ProfileSuccess(message: logoutMessage));

      if (context.mounted) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          AppRoutes.onBoardingScreen,
              (route) => false,
        );
      }
    } catch (e) {
      if (!isClosed) emit(ProfileError(message: e.toString()));
      
      final currentContext = navigatorKey.currentContext;
      if (currentContext != null && currentContext.mounted) {
        getIt<AlertService>().showAlert(
          context: currentContext,
          title:  LocaleKeys.error.tr(),
          subtitle: e.toString(),
          status: AlertStatus.error,
        );
      }
    }
  }

  Future<void> loadProfile() async {
    if (!isClosed) emit(ProfileLoading());

    try {
      final profile = await getProfileUseCase.execute();

      profileData = profile;

      nameController.text = profile.name;
      phoneController.text = profile.phone;
      emailController.text = profile.email;

      if (!isClosed) emit(ProfileLoaded(profile: profile));
    } catch (e) {
      if (!isClosed) emit(ProfileError(message: e.toString()));
    }
  }

  Future<void> updateProfile(Map<String, dynamic> updatedData,
      BuildContext context) async {
    try {
      if (!isClosed) emit(ProfileLoading());
      await updateProfileUseCase.execute(updatedData);
      await loadProfile();
      getIt<AlertService>().showAlert(
        context: context,
        title: LocaleKeys.success.tr(),
        subtitle: LocaleKeys.profileUpdatedSuccess.tr(),
        status: AlertStatus.success,
      );
      if (!isClosed) emit(ProfileUpdated());
    } catch (e) {
      if (!isClosed) emit(ProfileError(message: e.toString()));
      getIt<AlertService>().showAlert(
        context: context,
        title: LocaleKeys.error.tr(),
        subtitle: e.toString(),
        status: AlertStatus.error,
      );
    }
  }

  Future<void> changePassword(Map<String, dynamic> passwordData,
      BuildContext context) async {
    try {
      if (!isClosed) emit(ProfileLoading());

      // Check if any password field is not empty, only proceed if the password fields are edited
      final isPasswordEdited =
          currentPasswordController.text.isNotEmpty ||
              newPasswordController.text.isNotEmpty ||
              confirmPasswordController.text.isNotEmpty;

      if (isPasswordEdited) {
        // Validate password length
        if (newPasswordController.text.length < 8) {
          getIt<AlertService>().showAlert(
            context: context,
            title: LocaleKeys.error.tr(),
            subtitle: LocaleKeys.passwordLengthError.tr(), // Localization for error
            status: AlertStatus.error,
          );
          if (!isClosed) emit(ProfileError(message: LocaleKeys.passwordLengthError.tr())); // Localize the message
          clearPasswordControllers();
          return;
        }

        // Check if the passwords match
        if (confirmPasswordController.text != newPasswordController.text) {
          getIt<AlertService>().showAlert(
            context: context,
            title: LocaleKeys.error.tr(),
            subtitle: LocaleKeys.passwordMismatch.tr(),
            status: AlertStatus.error,
          );
          if (!isClosed) emit(ProfileError(message: LocaleKeys.passwordMismatch.tr())); // Localized mismatch message
          clearPasswordControllers();
          return;
        }

        // If password is valid and matches, proceed with password change
        await changePasswordUseCase.execute(passwordData);

        getIt<AlertService>().showAlert(
          context: context,
          title: LocaleKeys.success.tr(),
          subtitle: LocaleKeys.passwordChangedSuccess.tr(), // Localization for success
          status: AlertStatus.success,
        );

        clearPasswordControllers();
        if (!isClosed) emit(ProfileUpdated());
      } else {
        // If password fields are not edited, skip password change
        if (!isClosed) emit(ProfileError(message: LocaleKeys.passwordNotEdited.tr()));
        clearPasswordControllers();
        return;
      }
    } catch (e) {
      if (!isClosed) emit(ProfileError(message: e.toString()));

      getIt<AlertService>().showAlert(
        context: context,
        title: LocaleKeys.error.tr(),
        subtitle: e.toString(),
        status: AlertStatus.error,
      );

      clearPasswordControllers();
    }
  }


  Future<void> loadTerms(String locale) async {
    if (!isClosed) emit(TermsLoading());

    try {
      final terms = await getTermsAndConditionsUseCase(locale);
      if (!isClosed) emit(TermsLoaded(terms));
    } catch (e) {
      if (!isClosed) emit(TermsError(e.toString()));
    }
  }

  void clearPasswordControllers() {
    currentPasswordController.clear();
    newPasswordController.clear();
    confirmPasswordController.clear();
  }
}