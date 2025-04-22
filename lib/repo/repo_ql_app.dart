import 'dart:convert';

import 'package:qltool/bean/bean_ql_app.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../service_locator.dart';
import '../services/service_ql_api.dart';

abstract class QLAppRepository {
  Future<QLAppConfigBean?> getCacheAppConfig();
  Future<QLAppConfigBean> setAppConfig(QLAppConfigBean app);
  cacheAppConfig(QLAppConfigBean app);
  deleteAppConfig();
}

class QLAppRepositoryImpl implements QLAppRepository {

   final String _appConfigKey = 'qlAppConfig';

  @override
  Future<QLAppConfigBean?> getCacheAppConfig() async {
    final sp = await SharedPreferences.getInstance();
    final cache = sp.getString(_appConfigKey);
    if (cache != null) {
      try {
        final config = QLAppConfigBean.fromJson(jsonDecode(cache));
        _qlApiService = QLApiService(appConfig: config);
        _setupApiService();
        return config;
      } catch(_) {
        return null;
      }
    }
    return null;
  }

  @override
  Future<QLAppConfigBean> setAppConfig(QLAppConfigBean app) async {
    final api = QLApiService(appConfig: app);
    _qlApiService = api;
    _setupApiService();
    cacheAppConfig(app);
    return await api.checkAuth();
  }

  @override
  cacheAppConfig(QLAppConfigBean app) async {
    final sp = await SharedPreferences.getInstance();
    sp.setString(_appConfigKey, jsonEncode(app.toJson()));
  }

  @override
  deleteAppConfig() async {
    _qlApiService = null;
    _setupApiService();
    final sp = await SharedPreferences.getInstance();
    sp.remove(_appConfigKey);
  }

  QLApiService? _qlApiService;
   _setupApiService() {
     if (getIt.isRegistered<QLApiService>()) {
       getIt.unregister<QLApiService>();
     }
     if (_qlApiService != null) {
       getIt.registerSingleton<QLApiService>(_qlApiService!);
     }
   }
}
