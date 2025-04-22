import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qltool/bean/bean_ql_app.dart';

import '../generated/l10n.dart';

class EditQLAppDialog extends StatefulWidget {
  final QLAppConfigBean? bean;

  const EditQLAppDialog({super.key, required this.bean});

  @override
  State<StatefulWidget> createState() => _EditQLAppDialogState();
}

class _EditQLAppDialogState extends State<EditQLAppDialog> {
  late final TextEditingController _hostController;
  late final TextEditingController _idController;
  late final TextEditingController _secretController;

  @override
  void initState() {
    super.initState();
    _hostController = TextEditingController(text: widget.bean?.host);
    _idController = TextEditingController();
    _secretController = TextEditingController();

    // _hostController = TextEditingController(text: 'http://192.168.0.14:5701');
    // _idController = TextEditingController(text: '_A3lP5sBTzrW');
    // _secretController = TextEditingController(text: 'BE-fuWSA6_n_Digt8qhLcuDK');
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        margin: EdgeInsets.fromLTRB(20.w, 0, 20.w, 120.w),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10.w, horizontal: 15.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                S.current.editAppTitle,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(
                height: 10.w,
              ),
              // Text('Host', style: Theme.of(context).textTheme.bodyLarge,),
              TextField(
                controller: _hostController,
                decoration: InputDecoration(
                  hintText: S.current.editAppHostHint,
                  errorText: _hostError,
                ),
                onTapOutside: (PointerDownEvent event) {
                  FocusScope.of(context).requestFocus(FocusNode());
                },
                onChanged: _onHostTextChanged,
              ),
              TextField(
                controller: _idController,
                decoration: InputDecoration(
                  hintText: S.current.clientId,
                  errorText: _idError,
                ),
                onChanged: _onIDTextChanged,
                onTapOutside: (PointerDownEvent event) {
                  FocusScope.of(context).requestFocus(FocusNode());
                },
              ),
              TextField(
                controller: _secretController,
                decoration: InputDecoration(
                  hintText: S.current.clientSecret,
                  errorText: _secretError,
                ),
                onChanged: _onSecretTextChanged,
                onTapOutside: (PointerDownEvent event) {
                  FocusScope.of(context).requestFocus(FocusNode());
                },
              ),
              SizedBox(
                height: 10.w,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(S.current.cancel)),
                  SizedBox(
                    width: 8.w,
                  ),
                  TextButton(
                      onPressed: _onConfirm, child: Text(S.current.confirm))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  String? _hostError;
  String? _idError;
  String? _secretError;
  final _urlRegex = RegExp(
      r"https?://(www\.)?[-a-zA-Z0-9@:%._+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_+.~#?&/=]*)");

  _onHostTextChanged(String text) {
    if (text.contains(' ')) {
      final list = text.split(' ');
      if (list.length == 3) {
        setState(() {
          _hostController.text = list[0];
          _idController.text = list[1];
          _secretController.text = list[2];
        });
        return;
      }
    }
    final match = _urlRegex.hasMatch(text);
    if (match) {
      if (_hostError != null) {
        setState(() {
          _hostError = null;
        });
      }
    } else {
      if (_hostError == null) {
        setState(() {
          _hostError = S.current.errorTextServer;
        });
      }
    }
  }

  _onIDTextChanged(String text) {
    if (_idError != null && text.isNotEmpty) {
      setState(() {
        _idError = null;
      });
    }
  }

  _onSecretTextChanged(String text) {
    if (_secretError != null && text.isNotEmpty) {
      setState(() {
        _secretError = null;
      });
    }
  }

  _onConfirm() {
    final host = _hostController.text;
    final id = _idController.text;
    final secret = _secretController.text;
    if (host.isEmpty) {
      _hostError = S.current.errorTextServer;
    }
    if (id.isEmpty) {
      _idError = S.current.errorTextID;
    }
    if (secret.isEmpty) {
      _secretError = S.current.errorTextSecret;
    }
    if (_hostError != null || _idError != null || _secretError != null) {
      setState(() {

      });
      return;
    }
    Navigator.pop(context, QLAppConfigBean(host: host, clientId: id, clientSecret: secret));
  }
}
