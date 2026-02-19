import 'package:flutter/material.dart';

Future<dynamic> ttsDialog({
  required BuildContext context,
  String? title,
  String? speechText,
  Widget? accept,
  Widget? cancel,
  bool isDismissible = true,
}) async {
  final List<Widget> buttons = [];
  if (cancel != null) {
    buttons.add(cancel);
  }
  if (accept != null) {
    buttons.add(accept);
  }
  return await showDialog(
      barrierDismissible: isDismissible,
      context: context,
      builder: (BuildContext context) {
        // return TTSWidget(
        //   barrierDismissible: isDismissible,
        //   title: title,
        //   content: Text(
        //     speechText!,
        //     style: Theme.of(context).textTheme.bodyMedium,
        //     // textAlign: TextAlign.center,
        //   ),
        //   speechText: speechText,
        //   actions: buttons,
        // );
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5.0),
          ),
          elevation: 24,
          title: Text('$title'),
          content: Text('content test'),
          actions: buttons,
        );
      });
}
