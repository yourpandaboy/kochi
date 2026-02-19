import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kochi/features/profile/domain/models/profile.model.dart';

class ProfileStateNotifier extends StateNotifier<AsyncValue<Profile?>> {
  ProfileStateNotifier() : super(const AsyncLoading());

  void setProfile(Profile? profile) => state = AsyncData(profile);

  void setLoading() => state = const AsyncLoading();

  void setError(Object error, StackTrace stackTrace) =>
      state = AsyncError(error, stackTrace);
}

final currentProfileProvider =
    StateNotifierProvider<ProfileStateNotifier, AsyncValue<Profile?>>((ref) {
      return ProfileStateNotifier();
    });
