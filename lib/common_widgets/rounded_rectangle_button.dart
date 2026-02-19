import 'package:flutter/material.dart';
import 'package:kochi/common_widgets/dialogs.dart';
import 'package:kochi/utils/buttons.dart';

class RoundedRectangleButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Size? minimumSize;
  final Color? color;
  final Widget child;

  const RoundedRectangleButton({
    Key? key,
    this.onPressed,
    this.minimumSize,
    this.color,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return UcanButtons.simple(
      // minimumSize: Size.fromWidth(minWidth),
      minimumSize: minimumSize,
      // splashColor: splashColor,
      padding: EdgeInsets.all(8.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      backgroundColor: color,
      child: child,
      onPressed: () async {
        await showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text('title test'),
              actions: [
                // UcanButtons.accept(
                //   () async {
                //     onPressed;
                //     Navigator.pop(context);
                //   },
                // ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop(true);
                  },
                  child: const Text('test test'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
