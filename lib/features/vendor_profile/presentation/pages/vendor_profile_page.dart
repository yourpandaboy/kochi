import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kochi/constants/app_sizes.dart';
import 'package:kochi/features/vendor_profile/application/current_vendor_profile_provider.dart';
import 'package:kochi/localization/string_hardcoded.dart';

class VendorProfilePage extends ConsumerWidget {
  const VendorProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vendorProfileAsync = ref.watch(currentVendorProfileProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Profile'.hardcoded)),
      body: Padding(
        padding: const EdgeInsets.all(Sizes.p16),
        child: vendorProfileAsync.when(
          data: (vendorProfile) {
            final isSetUp = vendorProfile?.businessName?.isNotEmpty == true;

            if (!isSetUp) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.store_outlined, size: 64, color: Colors.grey),
                    gapH16,
                    Text(
                      'Your vendor profile is not set up yet.'.hardcoded,
                      style: Theme.of(context).textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    gapH8,
                    Text(
                      'Set it up so customers can find you.'.hardcoded,
                      style: Theme.of(context).textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                    gapH24,
                    FilledButton(
                      onPressed: () => context.push('/vendor/profile-setup'),
                      child: Text('Set up profile'.hardcoded),
                    ),
                  ],
                ),
              );
            }

            return ListView(
              children: [
                Center(
                  child: CircleAvatar(
                    radius: 48,
                    backgroundImage: vendorProfile?.logoUrl != null
                        ? NetworkImage(vendorProfile!.logoUrl!)
                        : null,
                    child: vendorProfile?.logoUrl == null
                        ? const Icon(Icons.store, size: 40)
                        : null,
                  ),
                ),
                gapH16,
                Center(
                  child: Text(
                    vendorProfile?.businessName ?? '',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                gapH4,
                Center(
                  child: Text(
                    vendorProfile?.category ?? '',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                gapH8,
                Center(
                  child: Text(
                    vendorProfile?.description ?? '',
                    style: Theme.of(context).textTheme.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                ),
                gapH24,
                OutlinedButton(
                  onPressed: () => context.push('/vendor/profile-setup'),
                  child: Text('Edit profile'.hardcoded),
                ),
              ],
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text(e.toString())),
        ),
      ),
    );
  }
}
