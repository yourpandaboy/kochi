import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:kochi/routing/app_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<bool> hasNetwork() async {
  try {
    final result = await InternetAddress.lookup('example.com');
    return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
  } on SocketException catch (_) {
    return false;
  }
}

Future<String> appVersion() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  final packageInfo = await PackageInfo.fromPlatform();

  String version = packageInfo.version;
  String build = packageInfo.buildNumber;
  String appVersion = "$version.$build";
  // prefs.setString(StorageKeys.appVersion, version);
  // String appEnv = dotenv.env['APP_ENV'] ?? "";
  // if (appEnv != 'production') {
  //   appVersion += ' [$appEnv]';
  // }
  return appVersion;
}

void showSnackbar(SnackbarInfo info, {BuildContext? ctx}) {
  Color bgColor = Colors.black;
  Color textColor = Colors.white;
  switch (info.type) {
    case SnackbarType.info:
      bgColor = Colors.lightBlue;
      break;
    case SnackbarType.warning:
      bgColor = Colors.yellow;
      textColor = Colors.black;
      break;
    case SnackbarType.danger:
      bgColor = Colors.redAccent;
      break;
  }
  ScaffoldMessenger.of(ctx ?? globalContext()!).showSnackBar(
    SnackBar(
      content: Text(info.text, style: TextStyle(color: textColor)),
      backgroundColor: bgColor,
    ),
  );
}

enum SnackbarType { info, warning, danger }

class SnackbarInfo {
  final String _text;
  final SnackbarType _type;

  SnackbarInfo(this._text, this._type);

  String get text => _text;
  SnackbarType get type => _type;
}
