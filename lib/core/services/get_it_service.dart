import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:raff_app/core/network/api_service.dart';

import '../../features/auth/data/repos/auth_repo.dart';
import '../../features/auth/data/repos/auth_repo_impl.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/home/data/repos/home_repo.dart';
import '../../features/home/data/repos/home_repo_impl.dart';
import '../../features/home/presentation/cubit/category_cubit.dart';
import '../network/dio_factory.dart';
import '../network/supabase_service.dart';
import '../shared/widgets/lang_cubit.dart';

final getIt = GetIt.instance;

void setupGetIt() {
  _setupServices();
  _setupRepos();
  _setupCubits();
}

void _setupServices() {
  getIt.registerLazySingleton<Dio>(() => DioFactory.dio);
  getIt.registerLazySingleton<SupabaseService>(() => SupabaseService());
  getIt.registerLazySingleton<ApiService>(() => ApiService(getIt()));
}

void _setupRepos() {
  getIt.registerLazySingleton<AuthRepo>(() => AuthRepoImpl(getIt()));
  getIt.registerLazySingleton<HomeRepo>(() => HomeRepoImpl(getIt()));
}

void _setupCubits() {
  getIt.registerFactory<LanguageCubit>(() => LanguageCubit());
  getIt.registerFactory<AuthCubit>(() => AuthCubit(getIt()));
  getIt.registerFactory<CategoryCubit>(() => CategoryCubit(getIt()));
}
