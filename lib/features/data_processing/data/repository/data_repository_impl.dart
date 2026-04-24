import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart' show compute;
import 'package:isolate_data/core/error/failure.dart';

import '../../domain/entities/data_entity.dart';
import '../../domain/repository/data_repository.dart';
import '../mappers/entity_isolate_transfer.dart';
import '../processing/data_process_computation.dart';

class DataRepositoryImpl implements DataRepository {
  int _requestId = 0;

  @override
  Future<Either<Failure, List<DataEntity>>> processData(
    List<DataEntity> input,
  ) async {
    if (input.isEmpty) {
      return Right(const <DataEntity>[]);
    }

    final currentId = ++_requestId;
    final payload = EntityIsolateTransfer.toPayload(input);
    try {
      final outMaps = await compute(
        dataProcessPayload,
        payload,
        debugLabel: 'dataProcessPayload',
      );
      if (currentId != _requestId) {
        return Left(ProcessingFailure('Stale request'));
      }
      return Right(
        EntityIsolateTransfer.fromPayloadList(
          List<dynamic>.from(outMaps),
        ),
      );
    } on FormatException catch (e) {
      return Left(ProcessingFailure(e.message));
    } on Object catch (e) {
      return Left(ProcessingFailure('Processing failed: $e'));
    }
  }
}
