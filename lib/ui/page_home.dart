import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qltool/generated/l10n.dart';
import 'package:qltool/ui/page_jd_cookies.dart';
import 'package:qltool/ui/page_ql_app.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  static const String routeName = '/';

  @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            S.current.homeTitle,
            style: TextStyle(
              fontSize: 18.sp,
            ),
          ),
        ),
        body: Container(
          width: double.infinity,
          alignment: Alignment.center,
          child: Wrap(
            runAlignment: WrapAlignment.center,
            direction: Axis.vertical,
            spacing: 12.w,
            children: [
              _getItemButton(() {
                Navigator.pushNamed(context, QLAppPage.routeName);
              }, S.current.qlApp),
              _getItemButton(() {
                Navigator.pushNamed(context, JDCookiesPage.routeName);
              }, S.current.jdCookie)
            ],
          ),
        ));
  }

  Widget _getItemButton(VoidCallback onPressed, String label) {
    return SizedBox(
      width: 200.w,
      child: ElevatedButton(
        onPressed: onPressed,
        child: Text(
          label,
          style: TextStyle(fontSize: 14.sp),
        ),
      ),
    );
  }
}
