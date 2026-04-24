import 'package:dartz/dartz.dart';
import 'package:isolate_data/core/error/failure.dart';
import '../entities/data_entity.dart';
import '../repository/data_repository.dart';

class ProcessDataUseCase {
  final DataRepository repository;

  ProcessDataUseCase(this.repository);

  Future<Either<Failure, List<DataEntity>>> call(List<DataEntity> input) {
    return repository.processData(input);
  }
}