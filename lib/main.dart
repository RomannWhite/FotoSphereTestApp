import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'FotoApp.dart';
import 'Model/Constants.dart';
import 'Model/Internet/CachedInternetWorker.dart';
import 'Model/Internet/Interfaces/ByteInternetWorker.dart';
import 'Model/Internet/Interfaces/SimpleInternetWorker.dart';
import 'Model/Internet/InternetWorker.dart';
import 'package:get_it/get_it.dart';
import 'Model/FotoLoader.dart';

void main() async {
  await Hive.initFlutter();

  GetIt.instance.registerSingleton<Box>(
    await Hive.openBox(Constants.CACHE_BOX_CONST),
    instanceName: Constants.CACHE_BOX_CONST,
  );
  GetIt.instance.registerLazySingleton<Dio>(() => Dio());
  GetIt.instance.registerLazySingleton<SimpleInternetWorker>(
    () => InternetWorker(),
  );
  GetIt.instance.registerLazySingleton<ByteInternetWorker>(
    () => GetIt.instance<SimpleInternetWorker>() as ByteInternetWorker,
  );
  GetIt.instance.registerLazySingleton<CachedInternetWorker>(
    () => CachedInternetWorker(),
  );
  GetIt.instance.registerLazySingleton(() => FotoLoader());

  runApp(const FotoApp());
}
