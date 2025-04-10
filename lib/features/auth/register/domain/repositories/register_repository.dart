import 'package:freshBakes/features/auth/register/domain/entities/user_entity.dart';
import 'package:freshBakes/features/auth/register/domain/use_cases/register_uc.dart';

abstract class RegisterRepository {
  Future<RegisterResponseEntity> registerUser(RegisterParams params);
}
