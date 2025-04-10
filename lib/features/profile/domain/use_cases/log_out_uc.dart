import 'package:freshBakes/features/profile/domain/repositories/profile_repository.dart';

class LogOutUseCase {
  final ProfileRepository profileRepository;

  LogOutUseCase({required this.profileRepository});

  Future<String> execute() async {
    try {
      return await profileRepository.logOut();
    } catch (e) {
       rethrow;
    }
  }
}
