import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/reset_password_usecase.dart';
import '../../domain/usecases/sign_in_with_google_usecase.dart';
import '../../domain/usecases/sign_out_usecase.dart';
import '../../domain/usecases/sign_up_usecase.dart';

class AuthNotifier extends ChangeNotifier {
  AuthNotifier({
    required LoginUseCase loginUseCase,
    required SignUpUseCase signUpUseCase,
    required ResetPasswordUseCase resetPasswordUseCase,
    required SignInWithGoogleUseCase signInWithGoogleUseCase,
    required SignOutUseCase signOutUseCase,
    required AuthRepository authRepository,
  })  : _loginUseCase = loginUseCase,
        _signUpUseCase = signUpUseCase,
        _resetPasswordUseCase = resetPasswordUseCase,
        _signInWithGoogleUseCase = signInWithGoogleUseCase,
        _signOutUseCase = signOutUseCase,
        _authRepository = authRepository {
    _user = _authRepository.currentUser;
    _authSubscription = _authRepository.authStateChanges.listen((user) {
      _user = user;
      notifyListeners();
    });
  }

  final LoginUseCase _loginUseCase;
  final SignUpUseCase _signUpUseCase;
  final ResetPasswordUseCase _resetPasswordUseCase;
  final SignInWithGoogleUseCase _signInWithGoogleUseCase;
  final SignOutUseCase _signOutUseCase;
  final AuthRepository _authRepository;

  StreamSubscription<UserEntity?>? _authSubscription;

  UserEntity? _user;
  bool _isLoading = false;
  String? _errorMessage;

  UserEntity? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _user != null;

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    return _runAuthAction(() => _loginUseCase(
          LoginParams(email: email, password: password),
        ));
  }

  Future<bool> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    return _runAuthAction(() => _signUpUseCase(
          SignUpParams(
            fullName: fullName,
            email: email,
            password: password,
          ),
        ));
  }

  Future<bool> resetPassword({required String email}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _resetPasswordUseCase(
      ResetPasswordParams(email: email),
    );

    _isLoading = false;
    return result.fold(
      (failure) {
        _errorMessage = failure.message;
        notifyListeners();
        return false;
      },
      (_) {
        notifyListeners();
        return true;
      },
    );
  }

  Future<bool> signInWithGoogle() async {
    return _runAuthAction(() => _signInWithGoogleUseCase(const NoParams()));
  }

  Future<void> signOut() async {
    _isLoading = true;
    notifyListeners();
    await _signOutUseCase(const NoParams());
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> _runAuthAction(
    Future<Either<Failure, UserEntity>> Function() action,
  ) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await action();

    _isLoading = false;
    return result.fold(
      (Failure failure) {
        if (failure is! CancelledFailure) {
          _errorMessage = failure.message;
        }
        notifyListeners();
        return false;
      },
      (UserEntity user) {
        _user = user;
        notifyListeners();
        return true;
      },
    );
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }
}
