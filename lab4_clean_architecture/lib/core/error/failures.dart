import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

class NetworkFailure extends Failure {
  const NetworkFailure()
      : super('No internet connection. Check your network and try again.');
}

class TimeoutFailure extends Failure {
  const TimeoutFailure()
      : super('The server is taking too long to respond. '
            'It may be waking up, please try again.');
}

class ServerFailure extends Failure {
  final int statusCode;
  ServerFailure(this.statusCode)
      : super('Server error ($statusCode). Please try again later.');

  @override
  List<Object?> get props => [message, statusCode];
}

class ParsingFailure extends Failure {
  const ParsingFailure()
      : super('We received data in an unexpected format.');
}
