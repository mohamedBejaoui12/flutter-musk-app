import 'dart:convert';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/secure_storage.dart';
import '../datasources/auth_remote_ds.dart';
import '../../domain/entities/user_entity.dart';
import '../models/user_model.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final SecureStorage secureStorage;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.secureStorage,
  });

  @override
  Future<Either<Failure, UserEntity>> login(String email, String password) async {
    try {
      final result = await remoteDataSource.login(email, password);
      
      // Persist JWT and User Data
      await secureStorage.saveToken(result.token);
      await secureStorage.saveUserData(jsonEncode(result.user.toJson()));
      
      return Right(result.user);
    } on ServerException catch (e) {
      if (e.statusCode == 401) return const Left(UnauthorizedFailure('Invalid email or password'));
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    try {
      final result = await remoteDataSource.register(
        firstName: firstName,
        lastName: lastName,
        email: email,
        password: password,
      );
      
      await secureStorage.saveToken(result.token);
      await secureStorage.saveUserData(jsonEncode(result.user.toJson()));
      
      return Right(result.user);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await secureStorage.clearAll();
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity?>> checkAuthStatus() async {
    try {
      final token = await secureStorage.getToken();
      if (token == null) return const Right(null);
      
      final userDataJson = await secureStorage.getUserData();
      if (userDataJson == null) return const Right(null);
      
      final user = UserModel.fromJson(jsonDecode(userDataJson));
      return Right(user);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
