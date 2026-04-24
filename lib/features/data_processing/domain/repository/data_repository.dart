import 'package:dartz/dartz.dart';
import 'package:isolate_data/core/error/failure.dart';
import '../entities/data_entity.dart';

abstract class DataRepository {
  Future<Either<Failure, List<DataEntity>>> processData(
      List<DataEntity> input);
}