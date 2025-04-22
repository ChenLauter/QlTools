import 'package:get_it/get_it.dart';
import 'package:qltool/repo/repo_ql_app.dart';
import 'package:qltool/repo/repo_ql_env.dart';

final getIt = GetIt.instance;

void setupLocator() {
  getIt.registerLazySingleton<QLAppRepository>(() => QLAppRepositoryImpl());
  getIt.registerLazySingleton<QLEnvRepository>(() => QLEnvRepositoryImpl());
}
