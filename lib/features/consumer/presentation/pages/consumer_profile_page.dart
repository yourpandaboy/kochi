import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kochi/constants/app_sizes.dart';
import 'package:kochi/features/authentication/data/auth_repository.dart';
import 'package:kochi/features/profile/application/current_profile_provider.dart';
import 'package:kochi/localization/string_hardcoded.dart';

class ConsumerProfilePage extends ConsumerWidget {
  const ConsumerProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(authStateChangesProvider);

    return userAsync.when(
      data: (user) {
        if (user == null) {
          return _GuestProfileView();
        }
        return _AuthenticatedProfileView();
      },
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(
        body: Center(child: Text(e.toString())),
      ),
    );
  }
}

class _GuestProfileView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile'.hardcoded)),
      body: Padding(
        padding: const EdgeInsets.all(Sizes.p24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.person_outline, size: 80, color: Colors.grey),
            gapH24,
            Text(
              'You\'re browsing as a guest'.hardcoded,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            gapH8,
            Text(
              'Create an account to save favorites and more.'.hardcoded,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            gapH32,
            FilledButton(
              onPressed: () => context.push('/sign-in'),
              child: Text('Sign In'.hardcoded),
            ),
            gapH12,
            OutlinedButton(
              onPressed: () => context.push('/sign-in'),
              child: Text('Create Account'.hardcoded),
            ),
            gapH32,
            const Divider(),
            gapH16,
            OutlinedButton.icon(
              onPressed: () => context.push('/sign-in'),
              icon: const Icon(Icons.storefront_outlined),
              label: Text('Log in as Vendor'.hardcoded),
            ),
          ],
        ),
      ),
    );
  }
}

class _AuthenticatedProfileView extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(currentProfileProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Profile'.hardcoded)),
      body: Padding(
        padding: const EdgeInsets.all(Sizes.p16),
        child: profileAsync.when(
          data: (profile) {
            return ListView(
              children: [
                Center(
                  child: CircleAvatar(
                    radius: 48,
                    backgroundImage: profile?.photoUrl != null
                        ? NetworkImage(profile!.photoUrl!)
                        : null,
                    child: profile?.photoUrl == null
                        ? const Icon(Icons.person, size: 40)
                        : null,
                  ),
                ),
                gapH16,
                Center(
                  child: Text(
                    profile?.name ?? 'Anonymous'.hardcoded,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                if (profile?.bio != null && profile!.bio!.isNotEmpty) ...[
                  gapH8,
                  Center(
                    child: Text(
                      profile.bio!,
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
                gapH32,
                const Divider(),
                gapH16,
                ListTile(
                  leading: const Icon(Icons.storefront_outlined),
                  title: Text('Switch to Vendor'.hardcoded),
                  subtitle: Text('Manage your food stall or truck.'.hardcoded),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.go('/vendor'),
                ),
                gapH8,
                ListTile(
                  leading: const Icon(Icons.logout),
                  title: Text('Sign Out'.hardcoded),
                  onTap: () async {
                    await ref.read(authRepositoryProvider).signOut();
                  },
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
