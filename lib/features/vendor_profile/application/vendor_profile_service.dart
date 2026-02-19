import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:kochi/features/vendor_profile/application/current_vendor_profile_provider.dart';
import 'package:kochi/features/vendor_profile/data/vendor_profile_repository.dart';
import 'package:kochi/features/vendor_profile/domain/models/vendor_profile.model.dart';

final vendorProfileServiceProvider = Provider<VendorProfileService>((ref) {
  return VendorProfileService(ref);
});

class VendorProfileService {
  final Ref _ref;

  VendorProfileService(this._ref);

  Future<void> loadVendorProfile() async {
    _ref.read(currentVendorProfileProvider.notifier).setLoading();
    try {
      final profile = await _ref
          .read(vendorProfileRepositoryProvider)
          .getVendorProfile();
      _ref.read(currentVendorProfileProvider.notifier).setProfile(profile);
    } catch (e, st) {
      _ref.read(currentVendorProfileProvider.notifier).setError(e, st);
    }
  }

  Future<void> saveVendorProfile({
    required String businessName,
    required String description,
    required String category,
    String? logoUrl,
  }) async {
    final now = DateTime.now();
    final current = _ref.read(currentVendorProfileProvider).valueOrNull;
    final profile = VendorProfile(
      businessName: businessName,
      description: description,
      category: category,
      logoUrl: logoUrl ?? current?.logoUrl,
      updatedAt: now,
      createdAt: current?.createdAt ?? now,
    );
    await _ref
        .read(vendorProfileRepositoryProvider)
        .upsertVendorProfile(profile);
    _ref.read(currentVendorProfileProvider.notifier).setProfile(profile);
  }

  void updateLogoUrl(String logoUrl) {
    final current = _ref.read(currentVendorProfileProvider).valueOrNull;
    _ref
        .read(currentVendorProfileProvider.notifier)
        .setProfile(
          current?.copyWith(logoUrl: logoUrl, updatedAt: DateTime.now()),
        );
  }

  Future<void> setOnlineStatus(bool goOnline) async {
    double? latitude;
    double? longitude;

    if (goOnline) {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever ||
          permission == LocationPermission.denied) {
        throw Exception('Location permission denied');
      }
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      latitude = position.latitude;
      longitude = position.longitude;
    }

    await _ref
        .read(vendorProfileRepositoryProvider)
        .setOnlineStatus(
          isOnline: goOnline,
          latitude: latitude,
          longitude: longitude,
        );

    final current = _ref.read(currentVendorProfileProvider).valueOrNull;
    _ref
        .read(currentVendorProfileProvider.notifier)
        .setProfile(
          current?.copyWith(
            isOnline: goOnline,
            latitude: latitude,
            longitude: longitude,
            lastOnlineAt: goOnline ? DateTime.now() : current.lastOnlineAt,
          ),
        );
  }

  void clear() {
    _ref.read(currentVendorProfileProvider.notifier).setProfile(null);
  }
}
