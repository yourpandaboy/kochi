import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../application/profile_service.dart';
import '../../../../authentication/data/auth_repository.dart';
import 'package:kochi/utils/notifier_mounted.dart';

part 'create_profile_controller.g.dart';

@riverpod
class CreateProfileController extends _$CreateProfileController
    with NotifierMounted {
  @override
  FutureOr<void> build() {
    // nothing to do
  }

  Future<void> submit({
    required String name,
    String? bio,
    String? phone,
    String? photoUrl,
  }) async {
    final currentUser = ref.read(authRepositoryProvider).currentUser;
    if (currentUser == null) {
      throw AssertionError('User can\'t be null');
    }

    try {
      if (!mounted) return;
      await ref
          .read(profileServiceProvider)
          .createProfile(
            uid: currentUser.uid,
            name: name,
            bio: bio,
            phone: phone,
            photoUrl: photoUrl,
          );
    } catch (e) {
      // Handle error
      rethrow;
    }
  }
}
