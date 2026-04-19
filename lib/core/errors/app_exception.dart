sealed class AppException implements Exception {
  const AppException(this.message);
  final String message;
}

class AuthException extends AppException {
  const AuthException(super.message);
}

class NetworkException extends AppException {
  const NetworkException(super.message);
}

class NotFoundException extends AppException {
  const NotFoundException(super.message);
}

class PermissionException extends AppException {
  const PermissionException(super.message);
}

class ClaudeApiException extends AppException {
  const ClaudeApiException(super.message);
}
