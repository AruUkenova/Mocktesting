import 'package:get_it/get_it.dart';

import '../repositories/todo_repository.dart';
import '../repositories/todo_repository_impl.dart';
import '../services/api_client.dart';
import '../services/in_memory_db.dart';
import '../services/local_db.dart';
import '../services/real_api_client.dart';

final sl = GetIt.instance;

Future<void> setupProdDependencies() async {
  await sl.reset();

  sl.registerLazySingleton<ApiClient>(() => RealApiClient());
  sl.registerLazySingleton<LocalDb>(() => InMemoryDb());

  sl.registerLazySingleton<TodoRepository>(
    () => TodoRepositoryImpl(
      apiClient: sl<ApiClient>(),
      localDb: sl<LocalDb>(),
    ),
  );
}

Future<void> setupTestDependencies({
  required ApiClient apiClient,
  required LocalDb localDb,
}) async {
  await sl.reset();

  sl.registerSingleton<ApiClient>(apiClient);
  sl.registerSingleton<LocalDb>(localDb);

  sl.registerLazySingleton<TodoRepository>(
    () => TodoRepositoryImpl(
      apiClient: sl<ApiClient>(),
      localDb: sl<LocalDb>(),
    ),
  );
}