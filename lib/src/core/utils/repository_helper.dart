import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/app_exceptions.dart';
import 'package:tailoring/src/core/error/failures.dart';

Future<Either<Failure, T>> fetchSingleDataFromLocalStorage<T>({
  required Future<T?> Function(int) fetchLocalData,
  required int id,
  // bool? isUserInfo = false,
}) async {
  try {
    final data = await fetchLocalData(id);

    if (data != null) {
      return Right(data);
    } else {
      return Left(ServerFailure("Error fetch data local"));
    }
  } on LocalDBException catch (e) {
    return Left(ServerFailure("Can't fetch data from local storage $e"));
  }
}

Future<Either<Failure, List<T>>> fetchListOfDataFromLocalStorage<T>({
  required Future<List<T>> Function() fetchFromLocal,
}) async {
  try {
    final List<T> localData = await fetchFromLocal();

    return Right(localData);
  } on LocalDBException catch (e) {
    return Left(ServerFailure(e.toString()));
  }
}

// Future<Either<Failure, List<T>>> fetchListOfDataFromLocalStorageWithParams<T, M, P>({
//   required P param,
//   required Future<List<M>> Function(P) fetchFromLocal,
//   required T Function(M model) mapToEntity,
// }) async {
//   try {
//     final List<M> localData = await fetchFromLocal(param);
//     final List<T> entities = localData.map(mapToEntity).toList();
//     return Right(entities);
//   } on LocalDBException catch (e) {
//     return Left(ServerFailure(message: e.toString()));
//   }
// }

Future<Either<Failure, List<T>>>
fetchListOfDataFromLocalStorageWithParams<T, P>({
  required P param,
  required Future<List<T>> Function(P) fetchFromLocal,
}) async {
  try {
    final List<T> localData = await fetchFromLocal(param);
    return Right(localData);
  } on LocalDBException catch (e) {
    return Left(ServerFailure(e.toString()));
  }
}
