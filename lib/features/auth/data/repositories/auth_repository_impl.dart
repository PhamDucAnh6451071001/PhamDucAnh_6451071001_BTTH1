import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remoteDataSource);

  final AuthRemoteDataSource _remoteDataSource;

  @override
  Stream<UserEntity?> get authStateChanges => _remoteDataSource.authStateChanges;

  @override
  UserEntity? get currentUser => _remoteDataSource.currentUser;

  @override
  Future<Either<Failure, UserEntity>> signInWithEmail({
    required String email,
    required String password,
  }) async {
    return _executeUser(() => _remoteDataSource.signInWithEmail(
          email: email,
          password: password,
        ));
  }

  @override
  Future<Either<Failure, UserEntity>> signUpWithEmail({
    required String fullName,
    required String email,
    required String password,
  }) async {
    return _executeUser(() => _remoteDataSource.signUpWithEmail(
          fullName: fullName,
          email: email,
          password: password,
        ));
  }

  @override
  Future<Either<Failure, void>> resetPassword({required String email}) async {
    return _executeVoid(() => _remoteDataSource.resetPassword(email: email));
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithGoogle() async {
    return _executeUser(_remoteDataSource.signInWithGoogle);
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    return _executeVoid(_remoteDataSource.signOut);
  }

  Future<Either<Failure, UserEntity>> _executeUser(
    Future<UserEntity> Function() action,
  ) async {
    try {
      final user = await action();
      return Right(user);
    } on AuthException catch (e) {
      if (e.message == '__cancelled__') {
        return const Left(CancelledFailure());
      }
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (_) {
      return const Left(ServerFailure());
    }
  }

  Future<Either<Failure, void>> _executeVoid(
    Future<void> Function() action,
  ) async {
    try {
      await action();
      return const Right(null);
    } on AuthException catch (e) {
      if (e.message == '__cancelled__') {
        return const Left(CancelledFailure());
      }
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (_) {
      return const Left(ServerFailure());
    }
  }
}
