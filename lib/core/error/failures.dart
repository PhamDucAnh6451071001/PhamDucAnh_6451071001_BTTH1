import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  const Failure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Lỗi máy chủ']);
}

class AuthFailure extends Failure {
  const AuthFailure([super.message = 'Xác thực thất bại']);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

class CancelledFailure extends Failure {
  const CancelledFailure() : super('Đã hủy thao tác');
}
