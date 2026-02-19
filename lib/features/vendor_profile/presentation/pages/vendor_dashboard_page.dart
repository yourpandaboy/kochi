import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kochi/constants/app_sizes.dart';
import 'package:kochi/features/profile/application/current_profile_provider.dart';
import 'package:kochi/features/profile/domain/models/profile.model.dart';
import 'package:kochi/features/vendor_profile/application/current_vendor_menu_items_provider.dart';
import 'package:kochi/features/vendor_profile/application/current_vendor_profile_provider.dart';
import 'package:kochi/features/vendor_profile/domain/models/vendor_menu_item.model.dart';
import 'package:kochi/localization/string_hardcoded.dart';

class VendorDashboardPage extends ConsumerWidget {
  const VendorDashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(currentProfileProvider);
    final vendorProfileAsync = ref.watch(currentVendorProfileProvider);
    final menuItemsAsync = ref.watch(currentVendorMenuItemsProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Vendor Dashboard'.hardcoded)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/vendor/menu-item/new'),
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(Sizes.p16),
        child: profileAsync.when(
          data: (profile) {
            final vendorStatus =
                profile?.vendorStatusResolved ?? VendorStatus.none;
            final activeRole = profile?.activeRoleResolved ?? AppRole.consumer;

            if (activeRole != AppRole.vendor ||
                vendorStatus != VendorStatus.approved) {
              return Center(
                child: Text(
                  'Switch to Vendor mode and get approved to access dashboard.'
                      .hardcoded,
                ),
              );
            }

            return vendorProfileAsync.when(
              data: (vendorProfile) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      vendorProfile?.businessName ?? 'Your business'.hardcoded,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    gapH4,
                    Text(
                      vendorProfile?.category ?? '',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    gapH16,
                    Row(
                      children: [
                        OutlinedButton(
                          onPressed: () =>
                              context.push('/vendor/profile-setup'),
                          child: Text('Edit vendor profile'.hardcoded),
                        ),
                        gapW12,
                        OutlinedButton(
                          onPressed: () =>
                              context.push('/vendor/menu-item/new'),
                          child: Text('Add menu item'.hardcoded),
                        ),
                      ],
                    ),
                    gapH24,
                    Text(
                      'Menu'.hardcoded,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    gapH8,
                    Expanded(
                      child: menuItemsAsync.when(
                        data: (items) {
                          if (items.isEmpty) {
                            return Center(
                              child: Text('No menu items yet'.hardcoded),
                            );
                          }

                          return ListView.separated(
                            itemCount: items.length,
                            separatorBuilder: (_, __) =>
                                const Divider(height: 1),
                            itemBuilder: (context, index) {
                              final item = items[index];
                              return _MenuItemTile(item: item);
                            },
                          );
                        },
                        loading: () =>
                            const Center(child: CircularProgressIndicator()),
                        error: (e, st) => Center(child: Text(e.toString())),
                      ),
                    ),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, st) => Center(child: Text(e.toString())),
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, st) => Center(child: Text(e.toString())),
        ),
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
        backgroundImage: item.photoUrl != null
            ? NetworkImage(item.photoUrl!)
            : null,
        child: item.photoUrl == null ? const Icon(Icons.fastfood) : null,
      ),
      title: Text(item.name),
      subtitle: Text('¥${item.priceYen}'.hardcoded),
      trailing: Icon(
        item.isAvailable ? Icons.check_circle : Icons.cancel,
        color: item.isAvailable ? Colors.green.shade700 : Colors.grey,
      ),
      onTap: () => context.push('/vendor/menu-item/${item.id}'),
    );
  }
}
