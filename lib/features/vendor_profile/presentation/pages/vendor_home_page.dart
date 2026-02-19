import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kochi/constants/app_sizes.dart';
import 'package:kochi/features/vendor_profile/application/current_vendor_profile_provider.dart';
import 'package:kochi/features/vendor_profile/application/vendor_profile_controller.dart';
import 'package:kochi/localization/string_hardcoded.dart';

class VendorHomePage extends ConsumerWidget {
  const VendorHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vendorProfileAsync = ref.watch(currentVendorProfileProvider);
    final controllerState = ref.watch(vendorProfileControllerProvider);

    ref.listen<AsyncValue<void>>(vendorProfileControllerProvider, (_, state) {
      if (state is AsyncError) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(state.error.toString())));
      }
    });

    final isLoading = controllerState is AsyncLoading;

    return Scaffold(
      appBar: AppBar(title: Text('Home'.hardcoded)),
      body: Padding(
        padding: const EdgeInsets.all(Sizes.p16),
        child: vendorProfileAsync.when(
          data: (vendorProfile) {
            final isOnline = vendorProfile?.isOnline ?? false;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  vendorProfile?.businessName ?? 'Your business'.hardcoded,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                gapH4,
                Text(
                  vendorProfile?.category ?? '',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                gapH32,
                Center(
                  child: Column(
                    children: [
                      Icon(
                        isOnline ? Icons.location_on : Icons.location_off,
                        size: 64,
                        color: isOnline ? Colors.green.shade600 : Colors.grey,
                      ),
                      gapH16,
                      Text(
                        isOnline
                            ? 'You are online'.hardcoded
                            : 'You are offline'.hardcoded,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      gapH8,
                      Text(
                        isOnline
                            ? 'Customers can discover you now.'.hardcoded
                            : 'Go online to start receiving customers.'
                                  .hardcoded,
                        style: Theme.of(context).textTheme.bodySmall,
                        textAlign: TextAlign.center,
                      ),
                      gapH24,
                      isLoading
                          ? const CircularProgressIndicator()
                          : FilledButton.icon(
                              onPressed: () => ref
                                  .read(
                                    vendorProfileControllerProvider.notifier,
                                  )
                                  .setOnlineStatus(!isOnline),
                              icon: Icon(
                                isOnline
                                    ? Icons.location_off
                                    : Icons.location_on,
                              ),
                              label: Text(
                                isOnline
                                    ? 'Go Offline'.hardcoded
                                    : 'Go Online'.hardcoded,
                              ),
                              style: isOnline
                                  ? FilledButton.styleFrom(
                                      backgroundColor: Colors.grey.shade600,
                                    )
                                  : null,
                            ),
                    ],
                  ),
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
