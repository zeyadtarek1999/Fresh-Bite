import 'package:freshBakes/features/auth/register/domain/entities/user_entity.dart';
import 'package:freshBakes/features/auth/register/domain/repositories/register_repository.dart';

class RegisterParams {
  final String name;
  final String email;
  final String phone;
  final String password;

  RegisterParams({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
    };
  }
}
class RegisterUseCase {
  final RegisterRepository repository;

   RegisterUseCase(  this.repository );

   Future<RegisterResponseEntity> call(RegisterParams params) async {
    try {
       final registerResponse = await repository.registerUser(params);
      return registerResponse;
    } catch (error) {
       rethrow;
    }
  }
}
