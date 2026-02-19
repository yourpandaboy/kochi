import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kochi/features/authentication/data/auth_repository.dart';
import 'package:kochi/features/profile/data/profile_repository.dart';
import 'package:kochi/theme/color_styles.dart';

class ProfileHeader extends ConsumerWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.read(authRepositoryProvider).currentUser;
    final profile = ref.watch(profileRepositoryProvider).getProfile();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 50),
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  spreadRadius: 2,
                  blurRadius: 10,
                ),
              ],
            ),
            child: FutureBuilder(
              future: profile,
              builder: (context, snapshot) {
                return CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.white,
                  backgroundImage: snapshot.data?.photoUrl != null
                      ? NetworkImage(snapshot.data!.photoUrl!)
                      : const AssetImage('assets/images/blank-person.jpeg')
                            as ImageProvider,
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '${user?.name}',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => context.push('/profile/edit'),
            icon: const Icon(
              Icons.edit_outlined,
              size: 20,
              color: Colors.white,
            ),
            label: Text(
              'Edit Profile',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorStyles.kochiBlue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
