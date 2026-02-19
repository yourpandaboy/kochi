import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kochi/features/vendor_profile/application/vendor_profile_service.dart';

final vendorProfileControllerProvider =
    StateNotifierProvider<VendorProfileController, AsyncValue<void>>((ref) {
      return VendorProfileController(ref);
    });

class VendorProfileController extends StateNotifier<AsyncValue<void>> {
  VendorProfileController(this.ref) : super(const AsyncData(null));

  final Ref ref;

  Future<void> saveVendorProfile({
    required String businessName,
    required String description,
    required String category,
    String? logoUrl,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref
          .read(vendorProfileServiceProvider)
          .saveVendorProfile(
            businessName: businessName,
            description: description,
            category: category,
            logoUrl: logoUrl,
          );
    });
  }

  Future<void> setOnlineStatus(bool goOnline) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(vendorProfileServiceProvider).setOnlineStatus(goOnline),
    );
  }
}
