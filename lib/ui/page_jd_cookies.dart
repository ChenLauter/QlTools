import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:qltool/bean/bean_ql_env.dart';
import 'package:qltool/viewmodel/vm_jd_cookie.dart';
import 'package:webview_cookie_manager/webview_cookie_manager.dart';
import 'package:webview_flutter_plus/webview_flutter_plus.dart';
import '../generated/l10n.dart';

class JDCookiesPage extends StatefulWidget {
  const JDCookiesPage({
    super.key,
  });

  static const String routeName = '/jdCookies';

  @override
  State<StatefulWidget> createState() => _JDCookiesPageState();
}

class _JDCookiesPageState extends State<JDCookiesPage> {
  final String _homeUrl =
      'https://plogin.m.jd.com/login/login?appid=300&returnurl=https%3A%2F%2Fm.jd.com%2Flogin&source=wq_passport';
  late final WebViewControllerPlus _controller;
  final StreamController<double> _progressStream = StreamController();
  late final WebviewCookieManager _webviewCookieManager = WebviewCookieManager();

  @override
  void initState() {
    _initController();
    super.initState();
  }

  @override
  void dispose() {
    _progressStream.close();
    _vm.dispose();
    super.dispose();
  }

  late final JDCookiesViewModel _vm;

  _initController() async {
    _controller = WebViewControllerPlus();
    _controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(onPageStarted: (url) async {
        _progressStream.add(0);
      }, onProgress: (progress) {
        _progressStream.add(progress / 100.0);
      }, onPageFinished: (url) async {
        _progressStream.add(1);
      }, onNavigationRequest: (request) async {
        final uri = Uri.parse(request.url);
        // debugPrint('on navigate request ${request.url}');
        if (uri.scheme.startsWith(r'openapp.jdmobile')) {
          return NavigationDecision.prevent;
        }
        return NavigationDecision.navigate;
      }))
      ..loadRequest(Uri.parse(_homeUrl));
    _vm = JDCookiesViewModel();
  }

  static const int _popupItemFetch = 1;
  static const int _popupItemClear = 2;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<JDCookiesViewModel>.value(
      value: _vm,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          title: Text(
            S.current.jdCookiesFetch,
            style: TextStyle(
              fontSize: 18.sp,
            ),
          ),
          titleSpacing: 0,
          actions: [
            PopupMenuButton<int>(
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: _popupItemFetch,
                  child: Text(S.current.jdPopFetch),
                ),
                PopupMenuItem(
                  value: _popupItemClear,
                  child: Text(S.current.jdPopClear),
                ),
              ],
              position: PopupMenuPosition.under,
              onSelected: (value) {
                switch (value) {
                  case _popupItemFetch:
                    _getCookies();
                    break;
                  case _popupItemClear:
                    _showClearCacheDialog();
                    break;
                }
              },
              icon: Icon(Icons.more_horiz),
            ),
          ],
        ),
        body: Column(
          children: [
            _getProgressBar(),
            Expanded(
              child: WebViewWidget(
                controller: _controller,
              ),
            ),
          ],
        ),
        floatingActionButton:
            Selector<JDCookiesViewModel, (String, List<QLEnvBean>)?>(
          selector: (_, vm) => vm.sameNameEnvs,
          builder: (_, data, __) {
            if (data != null) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                _showConflictDialog(context, data);
              });
            }
            return SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _getProgressBar() {
    return StreamBuilder(
      stream: _progressStream.stream,
      builder: (context, snapshot) {
        return Offstage(
          offstage: snapshot.data == 1,
          child: LinearProgressIndicator(
            minHeight: 3,
            value: snapshot.data,
            color: Colors.blue,
            backgroundColor: Colors.grey[400],
          ),
        );
      },
    );
  }

  _getCookies() async {
    final cookies = await _webviewCookieManager.getCookies(_homeUrl);
    String key = '';
    String pin = '';
    for (final item in cookies) {
      if (item.name == 'pt_key') {
        key = item.value;
        continue;
      }
      if (item.name == 'pt_pin') {
        pin = item.value;
      }
    }
    if (key.isNotEmpty && pin.isNotEmpty) {
      _showRefreshDialog(key, pin);
    } else {
      Fluttertoast.showToast(msg: S.current.fetchJDCFailure);
    }
  }

  _showRefreshDialog(String key, String pin) {
    final data = 'pt_pin=$pin;pt_key=$key;';
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(S.current.fetchJDCSuccess),
          content: Text(
              'Key: ${key.replaceRange(4, key.length - 4, '********')}\nPin: $pin\n\n${S.current.update_jd_env}'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(S.current.cancel),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Clipboard.setData(ClipboardData(text: data));
                Fluttertoast.showToast(msg: S.current.copiedToClipboard);
              },
              child: Text(S.current.copy),
            ),
            TextButton(
              onPressed: () => _updateCookie(data),
              child: Text(S.current.update),
            ),
          ],
        );
      },
    );
  }

  _updateCookie(String data) async {
    Navigator.pop(context);
    _vm.update2Env(data);
  }

  _showClearCacheDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(S.current.jdClearDialogTitle),
          content: Text(S.current.jdClearDialogDesc),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(S.current.cancel),
            ),
            TextButton(
              onPressed: () {
                _webviewCookieManager.clearCookies();
                _controller.loadRequest(Uri.parse(_homeUrl));
                Navigator.pop(context);
              },
              child: Text(S.current.confirm),
            ),
          ],
        );
      },
    );
  }

  void _showConflictDialog(
      BuildContext context, (String, List<QLEnvBean>) data) {
    showDialog(
      context: context,
      builder: (context) {
        QLEnvBean? selected;
        final conflicts = data.$2;
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(S.current.jdSelectEnvTitle),
              content: SizedBox(
                width: double.maxFinite,
                height: MediaQuery.of(context).size.height * 0.4,
                child: Scrollbar(
                  thumbVisibility: true,
                  child: ListView.builder(
                    itemCount: conflicts.length,
                    itemBuilder: (context, index) {
                      final env = conflicts[index];
                      return RadioListTile<QLEnvBean>(
                        title: Text('${S.current.remarks}${env.remarks ?? ''}'),
                        subtitle: Text('${S.current.currentValue}${env.value}'),
                        value: env,
                        groupValue: selected,
                        onChanged: (QLEnvBean? value) {
                          setState(() {
                            selected = value;
                          });
                        },
                      );
                    },
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(S.current.cancel),
                ),
                ElevatedButton(
                  onPressed: selected == null
                      ? null
                      : () {
                          _vm.updateSpecificEnv(selected!,data.$1);
                          Navigator.pop(context);
                        },
                  child: Text(S.current.confirm),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
