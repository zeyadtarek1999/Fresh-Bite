import 'dart:developer';

import 'package:freshBakes/features/auth/register/data/data_sources/register_remote_data_source.dart';
import 'package:freshBakes/features/auth/register/domain/entities/user_entity.dart';
import 'package:freshBakes/features/auth/register/domain/repositories/register_repository.dart';
import 'package:freshBakes/features/auth/register/domain/use_cases/register_uc.dart';

class RegisterRepositoryImpl implements RegisterRepository {
  final RegisterRemoteDataSource remoteDataSource;

  RegisterRepositoryImpl({required this.remoteDataSource});

  @override
  Future<RegisterResponseEntity> registerUser(RegisterParams params) async {
    try {
       final response = await remoteDataSource.registerUser(params);

       return response;
    } catch (error) {
       log('[RegisterRepositoryImpl] Error: $error');
      rethrow;
    }
  }
}
