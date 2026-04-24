import '../../domain/entities/data_entity.dart';

abstract class DataState {}

class Initial extends DataState {}

class Loading extends DataState {}

class Loaded extends DataState {
  final List<DataEntity> data;
  Loaded(this.data);
}

class ErrorState extends DataState {
  final String message;
  ErrorState(this.message);
}
