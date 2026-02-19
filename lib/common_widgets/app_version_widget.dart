import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:tara_app/features/job/presentation/pages/homepage_controller.dart';

class AppVersionWidget extends ConsumerWidget {
  const AppVersionWidget({super.key, this.dev = false});
  final bool dev;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final String appVersion = ref.watch(appVersionProvider);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        dev
            ? Text(
                '[DEV] 1.0.0',
                style: Theme.of(
                  context,
                ).textTheme.titleSmall!.copyWith(fontWeight: FontWeight.normal),
              )
            : Text(
                '1.0.0',
                style: Theme.of(
                  context,
                ).textTheme.titleSmall!.copyWith(fontWeight: FontWeight.normal),
              ),
      ],
    );
  }
}
