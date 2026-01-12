import 'package:equatable/equatable.dart';

/// Base class for all failures in the application
/// Using Equatable for value equality
abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

/// Server failure (HTTP 500, unexpected errors)
class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Erro no servidor. Tente novamente.']);
}

/// Network failure (no internet connection)
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Sem conexão com a internet.']);
}

/// Cache failure (no cached data available)
class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Nenhum dado disponível offline.']);
}

/// Not found failure (HTTP 404)
class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'Recurso não encontrado.']);
}
