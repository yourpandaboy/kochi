import 'package:flutter/material.dart';
import 'package:kochi/localization/string_hardcoded.dart';
import 'package:kochi/theme/color_styles.dart';

final RoundedRectangleBorder roundedRectangleShaped = RoundedRectangleBorder(
  side: BorderSide(color: ColorStyles.kochiBlue, width: 1),
  borderRadius: BorderRadius.circular(8.0),
);

ButtonStyle standOutButtonStyle = ElevatedButton.styleFrom(
  // onSurface: Colors.red,
  shape: roundedRectangleShaped,
  minimumSize: const Size(100, 50),
  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
);

ButtonStyle outLineButtonStyle = ElevatedButton.styleFrom(
  shape: const StadiumBorder(),
  // minimumSize: const Size(50, 50),
  minimumSize: Size.zero,
  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 7),
  foregroundColor: ColorStyles.kochiBlue,
  backgroundColor: ColorStyles.kochiBlue,
  disabledForegroundColor: Colors.transparent,
  side: BorderSide(width: 2.0, color: Colors.white),
);

ButtonStyle filterOutLineButtonStyle = ElevatedButton.styleFrom(
  // shape: roundedRectangleShaped,
  minimumSize: const Size(100, 50),
  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
  foregroundColor: Colors.blue,
  backgroundColor: Colors.white,
  disabledForegroundColor: Colors.transparent,
  side: BorderSide(width: 1.0, color: ColorStyles.kochiBlue),
);

colorOutline({required Color color}) => ElevatedButton.styleFrom(
  shape: roundedRectangleShaped,
  minimumSize: const Size(100, 50),
  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
  foregroundColor: Colors.red,
  backgroundColor: Colors.white,
  disabledForegroundColor: Colors.transparent,
  side: BorderSide(width: 1.0, color: color),
);

ButtonStyle roundedButtonStyle = ElevatedButton.styleFrom(
  minimumSize: const Size(100, 50),
  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
  shape: RoundedRectangleBorder(
    side: BorderSide(color: ColorStyles.kochiBlue, width: 1),
    borderRadius: new BorderRadius.circular(8.0),
  ),
);

class UcanButtons {
  static Widget cancel(Function onTap, {String? label}) {
    return ElevatedButton(
      onPressed: onTap as void Function()?,
      child: Text(label ?? 'no'.hardcoded),
      style: outLineButtonStyle,
    );
  }

  static Widget accept(Function onTap, {String? label}) {
    return ElevatedButton(
      onPressed: onTap as void Function()?,
      child: Text('YES'),
      style: standOutButtonStyle,
    );
  }

  static Widget standOutButton(Function? onTap, {String? label}) {
    return ElevatedButton(
      onPressed: onTap as void Function()?,
      child: Text(label!),
      style: roundedButtonStyle,
    );
  }

  static Widget outLineButton(Function? onTap, {String label = 'general.no'}) {
    return ElevatedButton(
      onPressed: onTap as void Function()?,
      child: Text(label),
      style: outLineButtonStyle,
    );
  }

  static ElevatedButton simple({
    required Widget child,
    VoidCallback? onPressed,
    EdgeInsetsGeometry? padding,
    OutlinedBorder? shape,
    Color? backgroundColor,
    Color? foregroundColor,
    Color? shadowColor,
    Color? onSurface,
    Size? minimumSize,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      child: child,
      style: ElevatedButton.styleFrom(
        padding: padding,
        shape: shape,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        minimumSize: minimumSize,
        shadowColor: shadowColor,
        disabledForegroundColor: onSurface,
      ),
    );
  }

  static ElevatedButton iconButton({
    required Widget icon,
    required VoidCallback? onPressed,
    required Widget label,
    EdgeInsetsGeometry? padding,
    OutlinedBorder? shape,
    Color? backgroundColor,
    Color? foregroundColor,
    Size? minimumSize,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: icon,
      label: label,
      style: colorOutline(color: Colors.red),
    );
  }

  static TextButton textButton({
    required Widget icon,
    required VoidCallback? onPressed,
    required Widget label,
    EdgeInsetsGeometry? padding,
    OutlinedBorder? shape,
    Color? backgroundColor,
    Color? foregroundColor,
    Size? minimumSize,
  }) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: icon,
      label: label,
      style: TextButton.styleFrom(
        padding: padding,
        shape: shape,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        minimumSize: minimumSize,
      ),
    );
  }

  static ElevatedButton icon({
    required Widget icon,
    required VoidCallback? onPressed,
    required Widget label,
    bool isStandOutButton = true, //standOutButtonStyle
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: icon,
      label: label,
      style: isStandOutButton ? standOutButtonStyle : outLineButtonStyle,
    );
  }
}
