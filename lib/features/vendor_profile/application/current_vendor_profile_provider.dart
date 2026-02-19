import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kochi/features/vendor_profile/domain/models/vendor_profile.model.dart';

class VendorProfileStateNotifier
    extends StateNotifier<AsyncValue<VendorProfile?>> {
  VendorProfileStateNotifier() : super(const AsyncLoading());

  void setProfile(VendorProfile? profile) => state = AsyncData(profile);

  void setLoading() => state = const AsyncLoading();

  void setError(Object error, StackTrace stackTrace) =>
      state = AsyncError(error, stackTrace);
}

final currentVendorProfileProvider =
    StateNotifierProvider<
      VendorProfileStateNotifier,
      AsyncValue<VendorProfile?>
    >((ref) {
      return VendorProfileStateNotifier();
    });
