import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../http/http_service.dart';
import '../storage/storage_service.dart';

final GetIt sl = GetIt.instance;

class ServiceLocator {
  static Future<void> init() async {
    // External dependencies
    final sharedPreferences = await SharedPreferences.getInstance();
    sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);
    
    // Core services
    sl.registerLazySingleton<Dio>(() => Dio());
    sl.registerLazySingleton<HttpService>(() => HttpServiceImpl(sl()));
    sl.registerLazySingleton<StorageService>(() => StorageServiceImpl(sl()));
    
    // Repositories will be registered here
    // Use cases will be registered here
    // Providers will be registered here
  }
}
