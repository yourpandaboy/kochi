import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kochi/common_widgets/action_text_button.dart';
import 'package:kochi/common_widgets/alert_dialogs.dart';
import 'package:kochi/common_widgets/responsive_center.dart';
import 'package:kochi/constants/app_sizes.dart';
import 'package:kochi/features/authentication/data/auth_repository.dart';
import 'package:kochi/features/authentication/domain/app_user.dart';
import 'package:kochi/features/authentication/presentation/account/account_screen_controller.dart';
import 'package:kochi/features/profile/application/current_profile_provider.dart';
import 'package:kochi/features/profile/application/profile_role_controller.dart';
import 'package:kochi/features/profile/domain/models/profile.model.dart';
import 'package:kochi/localization/string_hardcoded.dart';
import 'package:kochi/utils/async_value_ui.dart';

/// Simple account screen showing some user info and a logout button.
class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<AsyncValue>(
      accountScreenControllerProvider,
      (_, state) => state.showAlertDialogOnError(context),
    );
    final state = ref.watch(accountScreenControllerProvider);
    return Scaffold(
      appBar: AppBar(
        title: state.isLoading
            ? const CircularProgressIndicator()
            : Text('Account'.hardcoded),
        actions: [
          ActionTextButton(
            text: 'Logout'.hardcoded,
            onPressed: state.isLoading
                ? null
                : () async {
                    final logout = await showAlertDialog(
                      context: context,
                      title: 'Are you sure?'.hardcoded,
                      cancelActionText: 'Cancel'.hardcoded,
                      defaultActionText: 'Logout'.hardcoded,
                    );
                    if (logout == true) {
                      ref
                          .read(accountScreenControllerProvider.notifier)
                          .signOut();
                    }
                  },
          ),
        ],
      ),
      body: const ResponsiveCenter(
        padding: EdgeInsets.symmetric(horizontal: Sizes.p16),
        child: AccountScreenContents(),
      ),
    );
  }
}

/// Simple user data table showing the uid and email
class AccountScreenContents extends ConsumerWidget {
  const AccountScreenContents({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateChangesProvider).value;
    if (user == null) {
      return const SizedBox.shrink();
    }

    ref.listen<AsyncValue>(
      profileRoleControllerProvider,
      (_, state) => state.showAlertDialogOnError(context),
    );

    final roleActionState = ref.watch(profileRoleControllerProvider);
    final profileAsync = ref.watch(currentProfileProvider);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(user.uid, style: Theme.of(context).textTheme.bodySmall),
        gapH32,
        Text(user.email ?? '', style: Theme.of(context).textTheme.titleMedium),
        gapH16,
        EmailVerificationWidget(user: user),
        gapH32,
        profileAsync.when(
          data: (profile) {
            final activeRole = profile?.activeRoleResolved ?? AppRole.consumer;
            final vendorStatus =
                profile?.vendorStatusResolved ?? VendorStatus.none;

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Active role: ${activeRole.name}'.hardcoded,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                gapH8,
                Text(
                  'Vendor status: ${vendorStatus.name}'.hardcoded,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                gapH16,
                SegmentedButton<AppRole>(
                  segments: const [
                    ButtonSegment<AppRole>(
                      value: AppRole.consumer,
                      label: Text('Consumer'),
                    ),
                    ButtonSegment<AppRole>(
                      value: AppRole.vendor,
                      label: Text('Vendor'),
                    ),
                  ],
                  selected: <AppRole>{activeRole},
                  onSelectionChanged: roleActionState.isLoading
                      ? null
                      : (selection) async {
                          final selected = selection.first;
                          if (selected == AppRole.vendor &&
                              vendorStatus != VendorStatus.approved) {
                            await ref
                                .read(profileRoleControllerProvider.notifier)
                                .applyForVendorAutoApprove();
                            return;
                          }
                          await ref
                              .read(profileRoleControllerProvider.notifier)
                              .setActiveRole(selected);
                        },
                ),
                if (roleActionState.isLoading) ...[
                  gapH16,
                  const CircularProgressIndicator(),
                ],
                gapH16,
                OutlinedButton(
                  onPressed: roleActionState.isLoading
                      ? null
                      : () => context.push('/vendor/profile-setup'),
                  child: Text('Vendor profile setup'.hardcoded),
                ),
              ],
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, st) => Center(child: Text(e.toString())),
        ),
      ],
    );
  }
}

class EmailVerificationWidget extends ConsumerWidget {
  const EmailVerificationWidget({super.key, required this.user});
  final AppUser user;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(accountScreenControllerProvider);
    if (user.emailVerified == false) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          OutlinedButton(
            onPressed: state.isLoading
                ? null
                : () async {
                    final success = await ref
                        .read(accountScreenControllerProvider.notifier)
                        .sendEmailVerification(user);
                    if (success && context.mounted) {
                      showAlertDialog(
                        context: context,
                        title: 'Sent - now check your email'.hardcoded,
                      );
                    }
                  },
            child: Text(
              'Verify email'.hardcoded,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
        ],
      );
    } else {
      return Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Verified'.hardcoded,
            style: Theme.of(
              context,
            ).textTheme.titleMedium!.copyWith(color: Colors.green.shade700),
          ),
          gapW8,
          Icon(Icons.check_circle, color: Colors.green.shade700),
        ],
      );
    }
  }
}
