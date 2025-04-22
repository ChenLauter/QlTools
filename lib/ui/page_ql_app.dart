import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:qltool/bean/bean_ql_app.dart';
import 'package:qltool/common/load_status.dart';
import 'package:qltool/service_locator.dart';
import 'package:qltool/services/service_ql_api.dart';
import 'package:qltool/ui/dialog_edit_ql_app.dart';
import 'package:qltool/viewmodel/vm_ql.dart';
import 'package:qltool/viewmodel/vm_ql_item_module.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../generated/l10n.dart';

class QLAppPage extends StatefulWidget {
  const QLAppPage({super.key});

  static const String routeName = '/qlApp';

  @override
  State<StatefulWidget> createState() => _QLAppPageState();
}

class _QLAppPageState extends State<QLAppPage> {
  late final QLViewModel _vm = Provider.of<QLViewModel>(context);

  late final List<QLItemModuleViewModel> _itemModelVMList = _vm
      .getModuleList()
      .map((e) => QLItemModuleViewModel(name: e.$1, apiPath: e.$2))
      .toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text(
          S.current.qlApp,
          style: TextStyle(
            fontSize: 18.sp,
          ),
        ),
        titleSpacing: 0,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          children: [
            Card(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 10.w, horizontal: 15.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _getItemRow('${S.current.server}:', _vm.qlAppBean?.host,
                        canLaunch: true),
                    SizedBox(
                      height: 5.w,
                    ),
                    _getItemRow(
                      '${S.current.clientId}:',
                      _vm.qlAppBean?.clientId,
                    ),
                    SizedBox(
                      height: 5.w,
                    ),
                    _getItemRow(
                      '${S.current.clientSecret}:',
                      _formatSecret(
                        _vm.qlAppBean?.clientSecret,
                      ),
                    ),
                    SizedBox(height: 6.w,),
                    Text(S.current.qlAppCreateHint, style: TextStyle(fontSize: 10.sp, color: Colors.grey),),
                  ],
                ),
              ),
            ),
            MediaQuery.removePadding(
              context: context,
              removeTop: true,
              removeBottom: true,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 10.w),
                margin: EdgeInsets.only(top: 15.w, bottom: 20.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.w),
                  border: Border.all(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      width: 1.w),
                ),
                child: ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return _getItemModule(index);
                    },
                    separatorBuilder: (context, index) {
                      return Divider(
                        height: 15.w,
                        color: Theme.of(context).colorScheme.primaryContainer,
                        thickness: 1.w,
                      );
                    },
                    itemCount: _itemModelVMList.length),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Wrap(
                spacing: 10.w,
                children: [
                  _getItemButton(_showEditDialog, S.current.edit),
                  _getItemButton(
                    _onClickTest,
                    S.current.test,
                  ),
                  _getItemButton(_onDeleteServer, S.current.delete),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _getItemRow(String title, String? value, {bool canLaunch = false}) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(color: Colors.black87, fontSize: 14.sp),
        ),
        SizedBox(
          width: 10.w,
        ),
        Expanded(
          child: canLaunch
              ? InkWell(
                  onTap: () {
                    if (value != null) {
                      launchUrlString(value,
                          mode: LaunchMode.externalApplication);
                    }
                  },
                  child: Text(
                    '$value',
                    style: TextStyle(
                        color: Colors.blue,
                        fontSize: 14.sp,
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.blue),
                  ),
                )
              : Text(
                  '$value',
                  style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                ),
        ),
      ],
    );
  }

  Widget _getItemModule(int index) {
    return ChangeNotifierProvider.value(
        value: _itemModelVMList[index],
        child: Consumer<QLItemModuleViewModel>(
          builder: (context, vm, child) {
            final Widget state;
            switch (vm.status) {
              case LoadStatus.initial:
                state = Icon(
                  Icons.help_rounded,
                  color: Colors.grey.shade300,
                );
                break;
              case LoadStatus.loading:
                state = Text(
                  S.current.loadingDot,
                  style: TextStyle(fontSize: 11.sp, color: Colors.black38),
                );
                break;
              case LoadStatus.success:
                state = Icon(
                  Icons.check_circle_rounded,
                  color: Theme.of(context).primaryColor,
                );
                break;
              case LoadStatus.failure:
                state = Icon(
                  Icons.error_rounded,
                  color: Colors.red.shade400,
                );
                break;
            }
            return Padding(
              padding: EdgeInsets.only(left: 10.w, right: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    vm.name,
                    style:
                        TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
                  ),
                  state,
                ],
              ),
            );
          },
        ));
  }

  String _formatSecret(String? secret) {
    if (secret == null) {
      return 'null';
    }
    try {
      return secret.replaceRange(2, secret.length - 2, '******');
    } catch (_) {
      return '******';
    }
  }

  Widget _getItemButton(VoidCallback onPressed, String label) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(
        label,
        style: TextStyle(fontSize: 14.sp),
      ),
    );
  }

  _showEditDialog() async {
    final res = await showGeneralDialog(
      context: context,
      pageBuilder: (_, __, ___) {
        return EditQLAppDialog(
          bean: _vm.qlAppBean,
        );
      },
    );
    if (res != null) {
      final bean = res as QLAppConfigBean;
      await _vm.setApp(bean);
      _testAccessibility();
      debugPrint('get ql app bean ${bean.toJson()}');
    }
  }

  _onClickTest() {
    if (_vm.qlAppBean == null) {
      _showEditDialog();
    } else {
      _testAccessibility();
    }
  }

  _testAccessibility() {
    for (final item in _itemModelVMList) {
      item.load();
    }
  }

  _resetAccessibility() {
    for (final item in _itemModelVMList) {
      item.reset();
    }
  }

  _onDeleteServer() {
    if (_vm.qlAppBean != null) {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text(S.current.delAppTitle),
            content: Text(S.current.delAppDesc),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(S.current.cancel),
              ),
              TextButton(
                onPressed: () {
                  _vm.deleteApp();
                  _resetAccessibility();
                  Navigator.pop(context);
                },
                child: Text(S.current.confirm),
              ),
            ],
          );
        },
      );
    }
  }
}
