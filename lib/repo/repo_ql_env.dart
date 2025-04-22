import 'dart:convert';
import 'dart:io';
import 'package:qltool/bean/bean_ql_env.dart';
import 'package:qltool/services/service_ql_api.dart';

abstract class QLEnvRepository {
  Future<List<QLEnvBean>?> getQLEnvs();
  Future<QLEnvBean?> createQLEnvs(String name, String value, {String? remarks});
  Future<QLEnvBean?> updateEnv(int id, String name, String value);
  Future<bool> enableEnvs(int id);
}

class QLEnvRepositoryImpl extends QLEnvRepository {

  final String apiEnv = 'envs';
  final String apiEnvEnable = 'envs/enable';

  @override
  Future<List<QLEnvBean>?> getQLEnvs() async {
    final api = QLApiService.getInstance();
    if (api != null) {
      final rsp = await api.get<List<QLEnvBean>>(
        apiEnv,
        (json) => (json as List).map((e) => QLEnvBean.fromJson(e)).toList(),
      );
      return rsp.data;
    }
    return null;
  }

  @override
  Future<QLEnvBean?> createQLEnvs(String name, String value,
      {String? remarks}) async {
    final api = QLApiService.getInstance();
    if (api != null) {
      final body = {
        'name': name,
        'value': value,
      };
      if (remarks != null) {
        body['remarks'] = remarks;
      }
      // body list type
      final res = await api.post<List<QLEnvBean>>(
        apiEnv,
        [body],
        (json) => (json as List).map((e) => QLEnvBean.fromJson(e)).toList(),
      );
      return res.data?.elementAtOrNull(0);
    }
    return null;
  }

  @override
  Future<QLEnvBean?> updateEnv(int id, String name, String value) async {
    final api = QLApiService.getInstance();
    if (api != null) {
      final body = {
        'id': '$id',
        'name': name,
        'value': value,
      };
      final res = await api.put<QLEnvBean>(apiEnv, body, (json) => QLEnvBean.fromJson(json as Map<String, dynamic>));
      return res.data;
    }
    return null;
  }

  @override
  Future<bool> enableEnvs(int id) async {
    final api = QLApiService.getInstance();
    if (api != null) {
      final res = await api.put<dynamic>(apiEnvEnable, jsonEncode([id]), (json) => (json),);
      return res.code == HttpStatus.ok;
    }
    return false;
  }
}
