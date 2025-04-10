import 'package:freshBakes/features/auth/sign_in/data/data_sources/login_remote_data_source.dart';
import 'package:freshBakes/features/auth/sign_in/domain/entities/login_entity.dart';
import 'package:freshBakes/features/auth/sign_in/domain/repositories/login_repository.dart';
import 'package:freshBakes/features/auth/sign_in/domain/use_cases/login_uc.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginRemoteDataSource remoteDataSource;

  LoginRepositoryImpl({required this.remoteDataSource});

  @override
  Future<LoginEntity> loginUser(LoginParams params) async {
    try {
      final loginModel = await remoteDataSource.loginUser(params);
      return loginModel;
    } catch (e) {
      rethrow;
    }
  }
}
