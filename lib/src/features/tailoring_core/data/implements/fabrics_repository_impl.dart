import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/utils/repository_helper.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/fabrics_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/fabrics_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/fabrics_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/fabrics_repository.dart';

class FabricsRepositoryImpl implements FabricsRepository {
  final FabricsLocalDataSource localDataSource;

  FabricsRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<FabricsEntity>>> fetchAllFabrics() async {
    return fetchListOfDataFromLocalStorage<FabricsEntity>(
      fetchFromLocal: localDataSource.fetchAllFabrics,
    );
  }

  @override
  Future<Either<Failure, List<FabricsEntity>>> getFabricsByCategory(
    int categoryId,
  ) async {
    return fetchListOfDataFromLocalStorage<FabricsEntity>(
      fetchFromLocal: () => localDataSource.fetchFabricsByCategory(categoryId),
    );
  }

  @override
  Future<Either<Failure, void>> addFabric(FabricsEntity entity) async {
    try {
      // التحقق من عدم تكرار كود القماش
      final exists = await localDataSource.checkFabricCodeExists(
        entity.fabricCode,
      );
      if (exists) {
        return Left(ServerFailure('كود القماش موجود مسبقاً'));
      }

      final response = await localDataSource.addFabric(
        FabricsModel.fromEntity(entity),
      );
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateFabric(FabricsEntity entity) async {
    try {
      // التحقق من عدم تكرار كود القماش (استثناء السجل الحالي)
      if (entity.id != null) {
        final exists = await localDataSource.checkFabricCodeExists(
          entity.fabricCode,
          excludeId: entity.id,
        );
        if (exists) {
          return Left(ServerFailure('كود القماش موجود مسبقاً'));
        }
      }

      final response = await localDataSource.updateFabric(
        FabricsModel.fromEntity(entity),
      );
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteFabric(int id) async {
    try {
      final response = await localDataSource.deleteFabric(id);
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> checkFabricCodeExists(
    String fabricCode, {
    int? excludeId,
  }) async {
    try {
      final exists = await localDataSource.checkFabricCodeExists(
        fabricCode,
        excludeId: excludeId,
      );
      return Right(exists);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
