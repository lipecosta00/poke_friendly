import 'package:dartz/dartz.dart';
import 'package:poke_friendly/core/error/failures.dart';

/// Base interface for all use cases in the application
/// Type: The return type of the use case
/// Params: The parameters required by the use case
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

/// Use case with no parameters
class NoParams {
  const NoParams();
}
