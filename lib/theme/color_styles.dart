import 'package:flutter/material.dart';
// import 'package:ucan_riverpod/app/utils/utilities.dart';

class ColorStyles {
  static AlignmentGeometry _beginAlignment = Alignment.topCenter;
  static AlignmentGeometry _endAlignment = Alignment.bottomCenter;

  static const String greyHex = '#808080';
  static const Color kochiGreen = Color.fromARGB(255, 188, 222, 198);
  static const Color kochiGreen2 = Color.fromARGB(255, 203, 229, 211);
  // static const Color kochiGreen = Color.fromARGB(255, 188, 222, 198);

  static const Color kochiBlue = Color(0xFF0097E0);
  static const Color kochiBlueDark = Color(0xFF0088CA);
  static const Color kochiBlueLight = Color(0xFF00AAFD);
  static const Color statusBar = Color.fromRGBO(8, 108, 162, 0.984);
  static Color? errorColor = Colors.redAccent[700];
  static Color? warningColor = Colors.amber[900];
  static Color? infoColor = Colors.blueAccent[600];
  static Color betterBlack = Color(0xB0000000);
  static Color drivingColor = Color(0xFF2285BB);
  static Color lowTemperature = Color(0xFF0080FF);
  static Color highTemperature = Color(0xFFE01300);
  static Color normalTemperature = Color(0xFF020000);

  // static LinearGradient kochiLinear = createGradient(kochiBlue);
  // //   buildGradient(_beginAlignment, _endAlignment, const [
  // // Color(0xFF3a47d5),
  // // Color(0xFF0097E0),
  // // Color(0xFF00d2ff),
  // // ]);
  // static LinearGradient ucanReverseLinear =
  //     // createGradient(colorCode)
  //     //     buildGradient(_beginAlignment, _endAlignment, const [
  //     //   Color(0xFF00d2ff),
  //     //   Color(0xFF0097E0),
  //     //   Color(0xFF3a47d5),
  //     // ]);
  //     buildGradient(_beginAlignment, _endAlignment,
  //         [lighten(ucanBlue, .05), ucanBlue, darken(ucanBlue, .05)]);

  static LinearGradient yellowLinear = buildGradient(
    _beginAlignment,
    _endAlignment,
    const [Color(0xFFFFE000), Color(0xFF799F0C)],
  );

  static LinearGradient brownLinear = buildGradient(
    _beginAlignment,
    _endAlignment,
    const [Color(0xFFD1913C), Color(0xFFFFD194)],
  );

  static LinearGradient redLinear = buildGradient(
    _beginAlignment,
    _endAlignment,
    const [Color(0xFFB20000), Color(0xFFFF1919)],
  );

  static LinearGradient titanium = buildGradient(
    _beginAlignment,
    _endAlignment,
    const [Color(0xff283048), Color(0xff859398)],
  );

  static LinearGradient lightGrey = buildGradient(
    _beginAlignment,
    _endAlignment,
    const [Color(0xffb5b5b5), Color(0xffcacaca)],
  );

  static LinearGradient buildGradient(
    AlignmentGeometry begin,
    AlignmentGeometry end,
    List<Color> colors,
  ) => LinearGradient(begin: begin, end: end, colors: colors);
}
