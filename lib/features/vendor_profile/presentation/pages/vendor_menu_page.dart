import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kochi/constants/app_sizes.dart';
import 'package:kochi/features/vendor_profile/application/current_vendor_menu_items_provider.dart';
import 'package:kochi/features/vendor_profile/domain/models/vendor_menu_item.model.dart';
import 'package:kochi/localization/string_hardcoded.dart';

class VendorMenuPage extends ConsumerWidget {
  const VendorMenuPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final menuItemsAsync = ref.watch(currentVendorMenuItemsProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Menu'.hardcoded)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/vendor/menu-item/new'),
        child: const Icon(Icons.add),
      ),
      body: menuItemsAsync.when(
        data: (items) {
          if (items.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.restaurant_menu, size: 64, color: Colors.grey),
                  gapH16,
                  Text(
                    'No menu items yet'.hardcoded,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  gapH8,
                  Text(
                    'Tap + to add your first item.'.hardcoded,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(Sizes.p16),
            itemCount: items.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final item = items[index];
              return _MenuItemTile(item: item);
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(e.toString())),
      ),
    );
  }
}

class _MenuItemTile extends StatelessWidget {
  const _MenuItemTile({required this.item});

  final VendorMenuItem item;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage:
            item.photoUrl != null ? NetworkImage(item.photoUrl!) : null,
        child: item.photoUrl == null ? const Icon(Icons.fastfood) : null,
      ),
      title: Text(item.name),
      subtitle: Text('¥${item.priceYen}'),
      trailing: Icon(
        item.isAvailable ? Icons.check_circle : Icons.cancel,
        color: item.isAvailable ? Colors.green.shade700 : Colors.grey,
      ),
      onTap: () => context.push('/vendor/menu-item/${item.id}'),
    );
  }
}
