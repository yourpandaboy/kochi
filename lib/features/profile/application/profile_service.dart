import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kochi/features/profile/application/current_profile_provider.dart';
import 'package:kochi/features/profile/data/profile_repository.dart';
import 'package:kochi/features/profile/domain/models/profile.model.dart';

final profileServiceProvider = Provider<ProfileService>((ref) {
  return ProfileService(ref);
});

class ProfileService {
  final Ref _ref;

  ProfileService(this._ref);

  Future<void> loadProfile() async {
    _ref.read(currentProfileProvider.notifier).setLoading();
    try {
      final profile = await _ref.read(profileRepositoryProvider).getProfile();
      _ref.read(currentProfileProvider.notifier).setProfile(profile);
    } catch (e, st) {
      _ref.read(currentProfileProvider.notifier).setError(e, st);
    }
  }

  Future<void> setActiveRole(AppRole role) async {
    await _ref.read(profileRepositoryProvider).setActiveRole(role);
    final current = _ref.read(currentProfileProvider).valueOrNull;
    _ref
        .read(currentProfileProvider.notifier)
        .setProfile(
          current?.copyWith(activeRole: role, updatedAt: DateTime.now()),
        );
  }

  Future<void> applyForVendorAutoApprove() async {
    await _ref.read(profileRepositoryProvider).applyForVendorAutoApprove();
    final current = _ref.read(currentProfileProvider).valueOrNull;
    _ref
        .read(currentProfileProvider.notifier)
        .setProfile(
          current?.copyWith(
            vendorStatus: VendorStatus.approved,
            activeRole: AppRole.vendor,
            updatedAt: DateTime.now(),
          ),
        );
  }

  void updatePhotoUrl(String photoUrl) {
    final current = _ref.read(currentProfileProvider).valueOrNull;
    _ref
        .read(currentProfileProvider.notifier)
        .setProfile(current?.copyWith(photoUrl: photoUrl));
  }

  Future<void> createProfile({
    required String uid,
    required String name,
    String? bio,
    String? phone,
    String? photoUrl,
  }) async {
    final profile = Profile(
      id: uid,
      name: name,
      bio: bio,
      phone: phone,
      photoUrl: photoUrl,
      profileCompleted: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      activeRole: AppRole.consumer,
      vendorStatus: VendorStatus.none,
    );
    await _ref.read(profileRepositoryProvider).createProfile(profile);
    _ref.read(currentProfileProvider.notifier).setProfile(profile);
  }

  void clear() {
    _ref.read(currentProfileProvider.notifier).setProfile(null);
  }
}
