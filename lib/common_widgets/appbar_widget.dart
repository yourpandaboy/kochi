import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kochi/features/authentication/data/auth_repository.dart';
import 'package:kochi/notifications/presentation/widgets/notification_bell.dart';
import 'package:kochi/theme/color_styles.dart';
import 'package:kochi/utils/buttons.dart';

class KochiAppBar extends ConsumerWidget implements PreferredSizeWidget {
  const KochiAppBar({
    super.key,
    this.actions,
    this.leading,
    this.showSwitchBtn,
    this.lead = true,
    this.title,
  });
  final Widget? leading;
  final List<Widget>? actions;
  final bool? showSwitchBtn;
  final bool? lead;
  final String? title;

  @override
  Size get preferredSize => const Size.fromHeight(50);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAdminUser =
        ref.watch(isCurrentUserAdminProvider).value ?? false; // nice
    print('ARE YOU AN ADMIN? ${isAdminUser}');
    final isSuperAdminUser =
        ref.watch(isCurrentUserAdminProvider).value ?? false;
    print('ARE YOU A SUPER ADMIN? ${isSuperAdminUser}');

    return AppBar(
      backgroundColor: ColorStyles.kochiBlue,
      titleSpacing: 0,
      automaticallyImplyLeading: lead ?? false,
      title: showSwitchBtn == true
          ? Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    title ?? "",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Expanded(child: Container()),
                  const NotificationBell(),
                ],
              ),
            )
          : Text(title ?? "", style: Theme.of(context).textTheme.titleLarge),
      toolbarHeight: 50,
      centerTitle: true,
      actions: actions,
      leading: leading,
    );
  }
}
