abstract class Failure {
  final bool status;
  final String message;

  Failure(this.status, this.message);
}

class ServerFailure extends Failure {
  ServerFailure(bool status, String message) : super(status, message);
}

class ConnectionFailure extends Failure {
  ConnectionFailure(bool status, String message) : super(status, message);
}

class DatabaseFailure extends Failure {
  DatabaseFailure(bool status, String message) : super(status, message);
}

class AuthenticationFailure extends Failure {
  AuthenticationFailure(bool status, String message) : super(status, message);
}

class NotFoundFailure extends Failure {
  NotFoundFailure(bool status, String message) : super(status, message);
}
