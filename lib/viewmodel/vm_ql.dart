import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:qltool/bean/bean_ql_app.dart';
import 'package:qltool/repo/repo_ql_app.dart';
import 'package:qltool/service_locator.dart';
import 'package:qltool/services/service_ql_api.dart';

import '../generated/l10n.dart';

class QLViewModel extends ChangeNotifier {
  final QLAppRepository _repo = getIt<QLAppRepository>();

  QLViewModel() {
    debugPrint('ql view model on create');
    loadQLApp();
  }

  QLAppConfigBean? qlAppBean;

  loadQLApp() async {
    qlAppBean = await _repo.getCacheAppConfig();
    notifyListeners();
  }

  Future<void> setApp(QLAppConfigBean app) async {
    qlAppBean = app;
    notifyListeners();
    // await get token first
    await _repo.setAppConfig(app);
  }


  deleteApp() async {
    qlAppBean = null;
    _repo.deleteAppConfig();
    notifyListeners();
  }

  List<(String, String)> getModuleList() {
    return [
      (S.current.scheduledTask, r'crons'),
      (S.current.envVar, 'envs'),
      (S.current.subsManage, 'subscriptions'),
      (S.current.configFile, 'configs'),
      (S.current.scriptManage, 'scripts'),
      (S.current.logManage, 'logs'),
      (S.current.depManage, 'dependencies'),
      (S.current.sysInfo, 'system'),
    ];
  }

}
