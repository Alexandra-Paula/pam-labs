class NetworkException implements Exception {
  const NetworkException();
}

class RequestTimeoutException implements Exception {
  const RequestTimeoutException();
}

class ServerException implements Exception {
  final int statusCode;
  const ServerException(this.statusCode);
}

class ParsingException implements Exception {
  const ParsingException();
}
