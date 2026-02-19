import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class KochiDismissible extends StatefulWidget {
  final Widget child;

  /// A widget that is stacked behind the child and is exposed when the child
  /// has been dragged up or to the left. It may only be specified when background
  /// has also been specified.
  final Widget? secondaryBackground;

  /// Called when the widget has been dismissed, after finishing resizing.
  final DismissDirectionCallback? onDismissed;

  /// Called when the widget changes size (i.e., when contracting before being dismissed).
  final VoidCallback? onResize;

  /// The direction in which the widget can be dismissed.
  final DismissDirection direction;

  /// Determines the way that drag start behavior is handled.
  ///
  /// If set to [DragStartBehavior.start], the drag gesture used to dismiss a
  /// dismissible will begin upon the detection of a drag gesture. If set to
  /// [DragStartBehavior.down] it will begin when a down event is first detected.
  ///
  /// In general, setting this to [DragStartBehavior.start] will make drag
  /// animation smoother and setting it to [DragStartBehavior.down] will make
  /// drag behavior feel slightly more reactive.
  ///
  /// By default, the drag start behavior is [DragStartBehavior.start].
  ///
  /// See also:
  ///
  ///  * [DragGestureRecognizer.dragStartBehavior], which gives an example for the different behaviors.
  final DragStartBehavior dragStartBehavior;

  KochiDismissible({
    required Key key,
    required this.child,
    this.secondaryBackground,
    this.onResize,
    this.onDismissed,
    this.direction = DismissDirection.horizontal,
    this.dragStartBehavior = DragStartBehavior.start,
  }) : super(key: key);

  @override
  _KochiDismissibleState createState() => _KochiDismissibleState();
}

class _KochiDismissibleState extends State<KochiDismissible> {
  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: widget.key!,
      direction: widget.direction,
      child: widget.child,
      background: Container(
        decoration: BoxDecoration(color: Colors.red),
        alignment: Alignment.centerRight,
        padding: EdgeInsets.only(right: 20.0),
        child: Icon(Icons.delete, color: Colors.white),
      ),
      confirmDismiss: (direction) => promptUser(direction),
      onDismissed: widget.onDismissed,
    );
  }

  Future<bool?> promptUser(DismissDirection direction) async {
    String action;
    if (direction == DismissDirection.endToStart) {
      // This is a delete action
      action = "delete";
    } else {
      // archiveItem();
      // This is an archive action
      action = "archive";
    }

    return await showDialog(
      barrierDismissible: true,
      context: context,
      builder: (BuildContext context) {
        return const AlertDialog(
          // barrierDismissible: isDismissible,
          title: Text('hello'),
          content: Text('hello'),
          // speechText: speechText,
        );
      },
    );
  }
}
