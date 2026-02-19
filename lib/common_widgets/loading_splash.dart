import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:kochi/localization/string_hardcoded.dart';

class LoadingSplash extends ConsumerWidget {
  const LoadingSplash({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          SpinKitDoubleBounce(
            color: Colors.white,
            size: 50.0,
            duration: const Duration(milliseconds: 1000),
          ),
          Padding(
            padding: EdgeInsets.only(top: 36.0),
            child: Text(
              'loading..'.hardcoded,
              style: TextStyle(color: Colors.white, fontSize: 24.0),
            ),
          ),
        ],
      ),
    );
  }
}
