import 'package:flutter/widgets.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:qltool/bean/bean_ql_env.dart';
import 'package:qltool/repo/repo_ql_env.dart';
import 'package:qltool/service_locator.dart';

import '../generated/l10n.dart';

class JDCookiesViewModel extends ChangeNotifier {
  late final _repo = getIt<QLEnvRepository>();

  final String _envName = 'JD_COOKIE';

  (String, List<QLEnvBean>)? sameNameEnvs;

  update2Env(String value) async {
    sameNameEnvs = null;
    final res = await _repo.getQLEnvs();
    if (res == null) {
      Fluttertoast.showToast(
          msg: S.current.envFetchError, toastLength: Toast.LENGTH_LONG);
      return;
    }
    final List<QLEnvBean> targets = [];
    for (final item in res) {
      if (item.name == _envName) {
        targets.add(item);
      }
    }
    if (targets.isEmpty) {
      // create env
      final res = await _repo.createQLEnvs(_envName, value);
      if (res != null) {
        Fluttertoast.showToast(
            msg: S.current.createJDEnvSuccess, toastLength: Toast.LENGTH_LONG);
      } else {
        Fluttertoast.showToast(
            msg: S.current.createJDEnvFailure, toastLength: Toast.LENGTH_LONG);
      }
    } else if (targets.length == 1) {
      final tar = targets[0];
      _updateAndEnableEnv(tar, value);
    } else {
      // choose env to update
      sameNameEnvs = (value, targets);
      notifyListeners();
    }
  }

  updateSpecificEnv(QLEnvBean bean, String value) {
    _updateAndEnableEnv(bean, value);
  }

  _updateAndEnableEnv(QLEnvBean bean, String value) async {
    final res = await _repo.updateEnv(bean.id, _envName, value);
    if (res != null) {
      Fluttertoast.showToast(
          msg: S.current.updateJDEnvSuccess, toastLength: Toast.LENGTH_LONG);
      if (res.status == QLEnvBean.statusDisable) {
        final enableRes = await _repo.enableEnvs(bean.id);
        if (enableRes) {
          Fluttertoast.showToast(
              msg: S.current.enableJDEnvSuccess,
              toastLength: Toast.LENGTH_LONG);
        } else {
          Fluttertoast.showToast(
              msg: S.current.enableJDEnvFailure,
              toastLength: Toast.LENGTH_LONG);
        }
      }
    } else {
      Fluttertoast.showToast(
          msg: S.current.updateJDEnvFailure, toastLength: Toast.LENGTH_LONG);
    }
  }
}
