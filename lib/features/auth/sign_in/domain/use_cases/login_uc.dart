import 'package:freshBakes/features/auth/sign_in/domain/entities/login_entity.dart';
import 'package:freshBakes/features/auth/sign_in/domain/repositories/login_repository.dart';

class LoginParams {
  final String email;
  final String password;

  LoginParams({
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
    'email': email,
    'password': password,
  };
}



class LoginUseCase {
  final LoginRepository repository;

  LoginUseCase(this.repository);

  Future<LoginEntity> call(LoginParams params) async {
    return await repository.loginUser(params);
  }
}
