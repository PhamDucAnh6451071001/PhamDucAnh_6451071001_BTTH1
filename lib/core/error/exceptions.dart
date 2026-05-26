class ServerException implements Exception {
  ServerException([this.message = 'Lỗi máy chủ']);

  final String message;
}

class AuthException implements Exception {
  AuthException([this.message = 'Xác thực thất bại']);

  final String message;
}
