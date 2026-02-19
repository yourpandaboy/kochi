import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kochi/constants/app_sizes.dart';
import 'package:kochi/localization/string_hardcoded.dart';

class ConsumerSearchPage extends ConsumerWidget {
  const ConsumerSearchPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text('Search'.hardcoded)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.search_outlined, size: 72, color: Colors.grey),
            gapH16,
            Text(
              'Coming soon'.hardcoded,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            gapH8,
            Text(
              'Search for vendors by name or category.'.hardcoded,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
