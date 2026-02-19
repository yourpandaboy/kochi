import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kochi/constants/app_sizes.dart';
import 'package:kochi/localization/string_hardcoded.dart';

class VendorMorePage extends ConsumerWidget {
  const VendorMorePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text('More'.hardcoded)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.more_horiz, size: 64, color: Colors.grey),
            gapH16,
            Text(
              'Coming soon'.hardcoded,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
