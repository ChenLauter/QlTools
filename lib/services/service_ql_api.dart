import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:qltool/bean/bean_ql_app.dart';
import 'package:qltool/bean/bean_ql_response.dart';
import 'package:qltool/common/load_status.dart';
import 'package:qltool/repo/repo_ql_app.dart';
import 'package:qltool/service_locator.dart';

import '../generated/l10n.dart';

class QLApiService {
  final QLAppConfigBean appConfig;

  QLApiService({required this.appConfig});

  late final Dio _dio = Dio(
    BaseOptions(
      baseUrl: Uri.parse(appConfig.host).replace(path: 'open/').toString(),
    ),
  )
    // ..httpClientAdapter = IOHttpClientAdapter(createHttpClient: () {
    //   return HttpClient()
    //     ..findProxy = (uri) {
    //       // 设置代理地址和端口
    //       return "PROXY 192.168.0.101:8888;";
    //     };
    // })
    ..interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (!options.path.endsWith('auth/token')) {
            options.headers['Authorization'] = appConfig.token;
          }
          handler.next(options);
        },
        onError: (error, handler) async {
          if (error.response?.statusCode == HttpStatus.unauthorized) {
            // debugPrint('catch 401 on ql api service');
            final options = error.requestOptions;
            if (options.extra["retry"] == true) {
              return handler.next(error);
            }
            options.extra["retry"] = true;
            await _getAuthToken();
            if (appConfig.token != null) {
              options.headers['Authorization'] = appConfig.token;
              try {
                final retryResponse = await _dio.fetch(options);
                return handler.resolve(retryResponse);
              } catch (e) {
                handler.reject(error);
              }
            } else {
              return handler.reject(error);
            }
          } else {
            handler.next(error);
          }
        },
      ),
    );

  Future<QLApiResponse<T>> get<T>(
    String path,
    T Function(Object? json) fromJsonT, {
    Map<String, dynamic>? queryParameters,
  }) async =>
      _request(
        () => _dio.get(path),
        fromJsonT,
      );

  Future<QLApiResponse<T>> post<T>(
          String path, Object data, T Function(Object? json) fromJsonT) async =>
      _request(() => _dio.post(path, data: data), fromJsonT);

  Future<QLApiResponse<T>> put<T>(
          String path, Object data, T Function(Object? json) fromJsonT) async =>
      _request(() => _dio.put(path, data: data), fromJsonT);

  Future<QLApiResponse<T>> _request<T>(Future<Response> Function() doRequest,
      T Function(Object? json) fromJsonT) async {
    try {
      final data = await doRequest.call();
      return QLApiResponse.fromJson(data.data, fromJsonT);
    } on DioException catch (e, trace) {
      try {
        // debugPrint(trace.toString());
        return QLApiResponse.fromJson(e.response!.data, fromJsonT);
      } catch (_, trace) {
        debugPrint(trace.toString());
        return QLApiResponse(
            code: e.response?.statusCode ?? -1, message: e.message, data: null);
      }
    } catch (_, trace) {
      debugPrint(trace.toString());
      return QLApiResponse(code: -1, message: 'unknown', data: null);
    }
  }

  Future<QLAppConfigBean> checkAuth() async {
    await _getAuthToken();
    return appConfig;
  }

  Completer<void>? _authCompleter;

  Future<void> _getAuthToken() async {
    if (_authCompleter != null) {
      return _authCompleter!.future;
    }
    _authCompleter = Completer();
    try {
      final rsp = await _dio.get('auth/token', queryParameters: {
        'client_id': appConfig.clientId,
        'client_secret': appConfig.clientSecret,
      });
      final code = rsp.data['code'];
      if (code == HttpStatus.ok) {
        final data = rsp.data['data'];
        final auth = "${data['token_type']} ${data['token']}";
        appConfig.token = auth;
        getIt<QLAppRepository>().cacheAppConfig(appConfig);
        _authCompleter!.complete();
      } else {
        appConfig.token = null;
        _authCompleter!.complete();
        Fluttertoast.showToast(msg: S.current.errorConfigMessage, toastLength: Toast.LENGTH_LONG);
      }
    } catch (e) {
      appConfig.token = null;
      _authCompleter!.completeError(e);
    } finally {
      _authCompleter = null;
    }
  }

  static QLApiService? getInstance() {
    if (getIt.isRegistered<QLApiService>()) {
      return getIt<QLApiService>();
    }
    return null;
  }
}
