import 'package:freshBakes/features/profile/domain/repositories/profile_repository.dart';
import 'package:freshBakes/features/profile/domain/entities/terms_entity.dart';

class GetTermsAndConditionsUseCase {
  final ProfileRepository repository;

  GetTermsAndConditionsUseCase({required this.repository});

  Future<TermsEntity> call(String locale) async {
    return await repository.getTermsAndConditions(locale);
  }
}
