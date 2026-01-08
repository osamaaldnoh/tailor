import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';

abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

abstract class StreamUseCase<Type, Params> {
  Stream<Either<Failure, Type>> call(Params params);
}

abstract class BaseUseCaseMult<Type, Params, Params1> {
  Future<Either<Failure, Type>> call(Params params, Params1 params1);
}
