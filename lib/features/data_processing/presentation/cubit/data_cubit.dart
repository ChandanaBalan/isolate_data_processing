import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isolate_data/core/error/failure.dart';

import '../../domain/entities/data_entity.dart';
import '../../domain/usecases/process_data_usecase.dart';
import 'data_state.dart';

class DataCubit extends Cubit<DataState> {
  DataCubit(this.useCase) : super(Initial());

  final ProcessDataUseCase useCase;

  int _requestId = 0;
  List<DataEntity>? _lastInput;

  /// Runs heavy work via [ProcessDataUseCase] on a background isolate; empty
  /// input is handled without spawning an isolate.
  Future<void> process(List<DataEntity> input) async {
    final id = ++_requestId;
    _lastInput = input;

    if (input.isEmpty) {
      _emitIfOpen(Loaded(const <DataEntity>[]));
      return;
    }

    _emitIfOpen(Loading());

    final result = await useCase(input);
    if (isClosed) return;
    if (id != _requestId) return;

    result.fold(
      (Failure f) => _emitIfOpen(ErrorState(f.message)),
      (data) => _emitIfOpen(Loaded(data)),
    );
  }

  void retry() {
    final input = _lastInput;
    if (input != null) {
      process(input);
    }
  }

  void _emitIfOpen(DataState state) {
    if (!isClosed) {
      emit(state);
    }
  }
}
