class UnauthorizedException implements Exception {
  final String message;
  UnauthorizedException({required this.message});
}

class BadRequestException implements Exception {
  final String message;
  BadRequestException({required this.message});
}

class ForbiddenException implements Exception {
  final String message;
  ForbiddenException({required this.message});
}

class NotFoundException implements Exception {
  final String message;
  NotFoundException({required this.message});
}

class DatabaseException implements Exception {
  final String message;

  DatabaseException({required this.message});
}
