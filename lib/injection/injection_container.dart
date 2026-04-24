import 'package:get_it/get_it.dart';
import '../features/data_processing/data/repository/data_repository_impl.dart';
import '../features/data_processing/domain/repository/data_repository.dart';
import '../features/data_processing/domain/usecases/process_data_usecase.dart';
import '../features/data_processing/presentation/cubit/data_cubit.dart';

final sl = GetIt.instance;

void init() {
  sl.registerLazySingleton<DataRepository>(() => DataRepositoryImpl());
  sl.registerLazySingleton(() => ProcessDataUseCase(sl()));
  sl.registerFactory(() => DataCubit(sl()));
}