import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kochi/constants/app_sizes.dart';
import 'package:kochi/localization/string_hardcoded.dart';

class ConsumerStampPage extends ConsumerWidget {
  const ConsumerStampPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text('Stamps & Coupons'.hardcoded)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.confirmation_number_outlined, size: 72, color: Colors.grey),
            gapH16,
            Text(
              'Coming soon'.hardcoded,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            gapH8,
            Text(
              'Collect stamps and redeem coupons from your favorite vendors.'.hardcoded,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
