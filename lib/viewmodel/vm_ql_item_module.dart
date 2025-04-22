import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:qltool/bean/bean_ql_app.dart';
import 'package:qltool/common/load_status.dart';
import 'package:qltool/service_locator.dart';
import 'package:qltool/services/service_ql_api.dart';

class QLItemModuleViewModel extends ChangeNotifier {
  final String name;
  final String apiPath;
  LoadStatus status = LoadStatus.initial;

  QLItemModuleViewModel({required this.name, required this.apiPath});

  load() async {
    status = LoadStatus.loading;
    notifyListeners();
    final apiService = getIt.get<QLApiService>();
    // debugPrint('get it api service $apiPath ${apiService.appConfig.toJson()}');
    final rsp = await apiService.get(apiPath, (json) => json);
    debugPrint('itemVM get $apiPath, status code is ${rsp.code}');
    status = rsp.code == HttpStatus.unauthorized
        ? LoadStatus.failure
        : rsp.code != -1
            ? LoadStatus.success
            : LoadStatus.failure;
    notifyListeners();
  }

  reset() {
    status = LoadStatus.initial;
    notifyListeners();
  }
}
