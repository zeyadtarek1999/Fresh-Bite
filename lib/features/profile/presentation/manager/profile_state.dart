part of 'profile_cubit.dart';

@immutable
abstract class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}
class ProfileUpdated extends ProfileState {}

class ProfileSuccess extends ProfileState {
  final String message;

  ProfileSuccess({required this.message});
}

class ProfileError extends ProfileState {
  final String message;

  ProfileError({required this.message});
}

class ProfilePasswordVisibilityChanged extends ProfileState {}

// Image Picking States
class ProfileImagePicking extends ProfileState {}

class ProfileImagePicked extends ProfileState {
  final File image;

  ProfileImagePicked(this.image);
}

class ProfileImagePickError extends ProfileState {
  final String error;

  ProfileImagePickError(this.error);
}

class ProfileImageCleared extends ProfileState {}
class ProfileLoaded extends ProfileState {
  final ProfileEntity profile;

  ProfileLoaded({required this.profile});
}

class TermsLoading extends ProfileState {}

class TermsLoaded extends ProfileState {
  final TermsEntity terms;
  TermsLoaded(this.terms);
}

class TermsError extends ProfileState {
  final String message;
  TermsError(this.message);
}