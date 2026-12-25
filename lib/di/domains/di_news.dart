import '../service _locator.dart';
import '../../utils/save_time_stamp.dart';
import '../../domain/data_sources/hive.dart';
import '../../data/services/storage_validity.dart';
import '../../domain/data_sources/dio_helper.dart';
import '../../presentation/cubits/news_cubit.dart';
import '../../providers/connectivity_provider.dart';
import '../../domain/data_sources/cache_helper.dart';
import '../../domain/repositories/hive_repository.dart';
import '../../domain/use_cases/update_date_use_case.dart';
import '../../domain/repositories/articles_repository.dart';
import '../../data/repositories_impl/search_repository.dart';
import '../../domain/use_cases/pagination_state_manager.dart';
import 'package:todays_news/presentation/cubits/search_cubit.dart';
import '../../data/repositories_impl/api_articles_repository.dart';
import '../../data/repositories_impl/hive_articles_repository.dart';
import '../../data/repositories_impl/hybrid_articles_repository.dart';
import '../../domain/use_cases/tab_use_cases/load_tab_data_use_case.dart';


class NewsDependencies {
  static void register() {
    // Repositories
    sl.registerLazySingleton<HiveRepository>(() =>
        HiveArticlesRepository(
            cacheHelper: sl<CacheHelper>(),
            saveTimeStamp: sl<SaveTimeStamp>(),
            hiveOperations: sl<HiveOperations>(),
            storageValidity: sl<StorageValidity>()
        ),
    );

    sl.registerLazySingleton<ArticlesRepository>(() =>
        ApiArticlesRepository(
            dioHelper: sl<DioHelper>()
        ),
      instanceName: 'api',
    );

    sl.registerLazySingleton<ArticlesRepository>(() =>
        SearchRepository(
            dioHelper: sl<DioHelper>()
        ),
      instanceName: 'search',
    );

    sl.registerLazySingleton<ArticlesRepository>(() =>
        HiveArticlesRepository(
            cacheHelper: sl<CacheHelper>(),
            saveTimeStamp: sl<SaveTimeStamp>(),
            hiveOperations: sl<HiveOperations>(),
            storageValidity: sl<StorageValidity>()
        ),
      instanceName: 'hive',
    );

    sl.registerLazySingleton<ArticlesRepository>(() =>
        HybridArticlesRepository(
            localRepository: sl<HiveRepository>(),
            apiRepository: sl<ArticlesRepository>(instanceName: 'api'),
            connectivityProvider: sl<ConnectivityProvider>()
        ),
      instanceName: 'hybrid',
    );

    // UseCase
    sl.registerLazySingleton<LoadDataUseCase>(() =>
        LoadDataUseCase(
            paginationHandler: sl<PaginationHandler>(),
          repository: sl<ArticlesRepository>(instanceName: 'hybrid')
        ),
        instanceName: 'hybrid'
    );

    sl.registerLazySingleton<LoadDataUseCase>(() =>
        LoadDataUseCase(
            paginationHandler: sl<PaginationHandler>(),
          repository: sl<ArticlesRepository>(instanceName: 'search')
        ),
        instanceName: 'search'
    );

    sl.registerLazySingleton<UpdateDateUseCase>(() =>
        UpdateDateUseCase(
            localRepository: sl<HiveRepository>(),
            apiRepository: sl<ArticlesRepository>(instanceName: 'api')
        )
    );

    // Cubit
    sl.registerFactory<NewsCubit>(() =>
        NewsCubit(
            updateDateUseCase: sl<UpdateDateUseCase>(),
            connectivityProvider: sl<ConnectivityProvider>(),
            loadDataUseCase: sl<LoadDataUseCase>(instanceName: 'hybrid')
        )
    );

    sl.registerFactory<SearchCubit>(() =>
        SearchCubit(
            connectivityProvider: sl<ConnectivityProvider>(),
            loadDataUseCase: sl<LoadDataUseCase>(instanceName: 'search')
        )
    );
  }
}