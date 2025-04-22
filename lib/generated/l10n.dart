// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name =
        (locale.countryCode?.isEmpty ?? false)
            ? locale.languageCode
            : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `QingLong Tool`
  String get homeTitle {
    return Intl.message('QingLong Tool', name: 'homeTitle', desc: '', args: []);
  }

  /// `QingLong App`
  String get qlApp {
    return Intl.message('QingLong App', name: 'qlApp', desc: '', args: []);
  }

  /// `JD Cookie`
  String get jdCookie {
    return Intl.message('JD Cookie', name: 'jdCookie', desc: '', args: []);
  }

  /// `Scheduled Tasks`
  String get scheduledTask {
    return Intl.message(
      'Scheduled Tasks',
      name: 'scheduledTask',
      desc: '',
      args: [],
    );
  }

  /// `Environment Variables`
  String get envVar {
    return Intl.message(
      'Environment Variables',
      name: 'envVar',
      desc: '',
      args: [],
    );
  }

  /// `Subscription Management`
  String get subsManage {
    return Intl.message(
      'Subscription Management',
      name: 'subsManage',
      desc: '',
      args: [],
    );
  }

  /// `Configuration Files`
  String get configFile {
    return Intl.message(
      'Configuration Files',
      name: 'configFile',
      desc: '',
      args: [],
    );
  }

  /// `Script Management`
  String get scriptManage {
    return Intl.message(
      'Script Management',
      name: 'scriptManage',
      desc: '',
      args: [],
    );
  }

  /// `Log Management`
  String get logManage {
    return Intl.message(
      'Log Management',
      name: 'logManage',
      desc: '',
      args: [],
    );
  }

  /// `Dependency Management`
  String get depManage {
    return Intl.message(
      'Dependency Management',
      name: 'depManage',
      desc: '',
      args: [],
    );
  }

  /// `System Information`
  String get sysInfo {
    return Intl.message(
      'System Information',
      name: 'sysInfo',
      desc: '',
      args: [],
    );
  }

  /// `Edit`
  String get edit {
    return Intl.message('Edit', name: 'edit', desc: '', args: []);
  }

  /// `Test`
  String get test {
    return Intl.message('Test', name: 'test', desc: '', args: []);
  }

  /// `Loading...`
  String get loadingDot {
    return Intl.message('Loading...', name: 'loadingDot', desc: '', args: []);
  }

  /// `Delete this ql app?`
  String get delAppTitle {
    return Intl.message(
      'Delete this ql app?',
      name: 'delAppTitle',
      desc: '',
      args: [],
    );
  }

  /// `Be sure that delete can not be undone!`
  String get delAppDesc {
    return Intl.message(
      'Be sure that delete can not be undone!',
      name: 'delAppDesc',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Confirm`
  String get confirm {
    return Intl.message('Confirm', name: 'confirm', desc: '', args: []);
  }

  /// `Delete`
  String get delete {
    return Intl.message('Delete', name: 'delete', desc: '', args: []);
  }

  /// `Edit QingLong App`
  String get editAppTitle {
    return Intl.message(
      'Edit QingLong App',
      name: 'editAppTitle',
      desc: '',
      args: [],
    );
  }

  /// `Server, eg:http://192.168.1.1:5700`
  String get editAppHostHint {
    return Intl.message(
      'Server, eg:http://192.168.1.1:5700',
      name: 'editAppHostHint',
      desc: '',
      args: [],
    );
  }

  /// `Server`
  String get server {
    return Intl.message('Server', name: 'server', desc: '', args: []);
  }

  /// `Client ID`
  String get clientId {
    return Intl.message('Client ID', name: 'clientId', desc: '', args: []);
  }

  /// `Client Secret`
  String get clientSecret {
    return Intl.message(
      'Client Secret',
      name: 'clientSecret',
      desc: '',
      args: [],
    );
  }

  /// `Invalid Server Host`
  String get errorTextServer {
    return Intl.message(
      'Invalid Server Host',
      name: 'errorTextServer',
      desc: '',
      args: [],
    );
  }

  /// `Invalid Client ID`
  String get errorTextID {
    return Intl.message(
      'Invalid Client ID',
      name: 'errorTextID',
      desc: '',
      args: [],
    );
  }

  /// `Invalid Client Secret`
  String get errorTextSecret {
    return Intl.message(
      'Invalid Client Secret',
      name: 'errorTextSecret',
      desc: '',
      args: [],
    );
  }

  /// `QingLong app error, Please check the configuration.`
  String get errorConfigMessage {
    return Intl.message(
      'QingLong app error, Please check the configuration.',
      name: 'errorConfigMessage',
      desc: '',
      args: [],
    );
  }

  /// `JD Cookies Fetch`
  String get jdCookiesFetch {
    return Intl.message(
      'JD Cookies Fetch',
      name: 'jdCookiesFetch',
      desc: '',
      args: [],
    );
  }

  /// `Fetch JD cookies successfully!`
  String get fetchJDCSuccess {
    return Intl.message(
      'Fetch JD cookies successfully!',
      name: 'fetchJDCSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Fetch JD cookies failed!!`
  String get fetchJDCFailure {
    return Intl.message(
      'Fetch JD cookies failed!!',
      name: 'fetchJDCFailure',
      desc: '',
      args: [],
    );
  }

  /// `Update to the QingLong environment variable now?`
  String get update_jd_env {
    return Intl.message(
      'Update to the QingLong environment variable now?',
      name: 'update_jd_env',
      desc: '',
      args: [],
    );
  }

  /// `Copy`
  String get copy {
    return Intl.message('Copy', name: 'copy', desc: '', args: []);
  }

  /// `Copied to clipboard!`
  String get copiedToClipboard {
    return Intl.message(
      'Copied to clipboard!',
      name: 'copiedToClipboard',
      desc: '',
      args: [],
    );
  }

  /// `Update`
  String get update {
    return Intl.message('Update', name: 'update', desc: '', args: []);
  }

  /// `Unable to obtain QingLong environment variables, please check the application configuration and permission allocation.`
  String get envFetchError {
    return Intl.message(
      'Unable to obtain QingLong environment variables, please check the application configuration and permission allocation.',
      name: 'envFetchError',
      desc: '',
      args: [],
    );
  }

  /// `Successfully created JD Cookies Env.`
  String get createJDEnvSuccess {
    return Intl.message(
      'Successfully created JD Cookies Env.',
      name: 'createJDEnvSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Failed created JD Cookies Env.`
  String get createJDEnvFailure {
    return Intl.message(
      'Failed created JD Cookies Env.',
      name: 'createJDEnvFailure',
      desc: '',
      args: [],
    );
  }

  /// `Successfully updated JD Cookies Env.`
  String get updateJDEnvSuccess {
    return Intl.message(
      'Successfully updated JD Cookies Env.',
      name: 'updateJDEnvSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Failed updated JD Cookies Env!`
  String get updateJDEnvFailure {
    return Intl.message(
      'Failed updated JD Cookies Env!',
      name: 'updateJDEnvFailure',
      desc: '',
      args: [],
    );
  }

  /// `Successfully enabled JD Cookies Env.`
  String get enableJDEnvSuccess {
    return Intl.message(
      'Successfully enabled JD Cookies Env.',
      name: 'enableJDEnvSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Failed enabled JD Cookies Env!`
  String get enableJDEnvFailure {
    return Intl.message(
      'Failed enabled JD Cookies Env!',
      name: 'enableJDEnvFailure',
      desc: '',
      args: [],
    );
  }

  /// `Fetch JD Cookies`
  String get jdPopFetch {
    return Intl.message(
      'Fetch JD Cookies',
      name: 'jdPopFetch',
      desc: '',
      args: [],
    );
  }

  /// `Clear cache`
  String get jdPopClear {
    return Intl.message('Clear cache', name: 'jdPopClear', desc: '', args: []);
  }

  /// `Clear local login status?`
  String get jdClearDialogTitle {
    return Intl.message(
      'Clear local login status?',
      name: 'jdClearDialogTitle',
      desc: '',
      args: [],
    );
  }

  /// `After clearing, you can log in to other accounts~`
  String get jdClearDialogDesc {
    return Intl.message(
      'After clearing, you can log in to other accounts~',
      name: 'jdClearDialogDesc',
      desc: '',
      args: [],
    );
  }

  /// `Please select the environment variables to update`
  String get jdSelectEnvTitle {
    return Intl.message(
      'Please select the environment variables to update',
      name: 'jdSelectEnvTitle',
      desc: '',
      args: [],
    );
  }

  /// `Remarks：`
  String get remarks {
    return Intl.message('Remarks：', name: 'remarks', desc: '', args: []);
  }

  /// `Current Value：`
  String get currentValue {
    return Intl.message(
      'Current Value：',
      name: 'currentValue',
      desc: '',
      args: [],
    );
  }

  /// `Tips: In the QingLong panel, System Settings - Application Settings - Create Application, and select Module permissions.`
  String get qlAppCreateHint {
    return Intl.message(
      'Tips: In the QingLong panel, System Settings - Application Settings - Create Application, and select Module permissions.',
      name: 'qlAppCreateHint',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'zh'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
