
import 'package:freshBakes/features/auth/sign_in/domain/entities/login_entity.dart';
import 'package:freshBakes/features/auth/sign_in/domain/use_cases/login_uc.dart';

abstract class LoginRepository {
  Future<LoginEntity> loginUser(LoginParams params);
}
