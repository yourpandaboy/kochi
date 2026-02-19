import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kochi/features/profile/application/profile_service.dart';
import 'package:kochi/features/profile/domain/models/profile.model.dart';
import 'package:kochi/features/vendor_profile/application/vendor_profile_service.dart';

final profileRoleControllerProvider =
    StateNotifierProvider<ProfileRoleController, AsyncValue<void>>((ref) {
      return ProfileRoleController(ref);
    });

class ProfileRoleController extends StateNotifier<AsyncValue<void>> {
  ProfileRoleController(this.ref) : super(const AsyncData(null));

  final Ref ref;

  Future<void> setActiveRole(AppRole role) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(profileServiceProvider).setActiveRole(role);
      if (role == AppRole.vendor) {
        await ref.read(vendorProfileServiceProvider).loadVendorProfile();
      }
    });
  }

  Future<void> applyForVendorAutoApprove() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(profileServiceProvider).applyForVendorAutoApprove();
      await ref.read(vendorProfileServiceProvider).loadVendorProfile();
    });
  }
}
