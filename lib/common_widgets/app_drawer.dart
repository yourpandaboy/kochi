import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kochi/features/authentication/data/auth_repository.dart';
import 'package:kochi/features/profile/data/profile_repository.dart';

class AppDrawer extends ConsumerWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAdminUser = ref.watch(isCurrentUserAdminProvider).value ?? false;
    final user = ref.read(authRepositoryProvider).currentUser;
    final profile = ref.watch(profileRepositoryProvider).getProfile();

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          FutureBuilder(
            future: profile,
            builder: (context, snapshot) {
              return UserAccountsDrawerHeader(
                accountName: Text(user?.name ?? 'User'),
                accountEmail: Text(user?.email ?? ''),
                currentAccountPicture: CircleAvatar(
                  backgroundImage: snapshot.data?.photoUrl != null
                      ? NetworkImage(snapshot.data!.photoUrl!)
                      : const AssetImage('assets/images/blank-person.jpeg')
                            as ImageProvider,
                  // child: user?.photoURL == null
                  //     ? Icon(Icons.person, size: 40)
                  //     : null,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                ),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Home'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          if (isAdminUser)
            ListTile(
              leading: Icon(Icons.people),
              title: Text('Applicants'),
              onTap: () {
                Navigator.pop(context);
                // Add navigation logic here
              },
            ),
          ListTile(
            leading: Icon(Icons.work),
            title: Text('My Jobs'),
            onTap: () {
              Navigator.pop(context);
              // Add navigation logic here
            },
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text('Profile'),
            onTap: () {
              Navigator.pop(context);
              // Add navigation logic here
            },
          ),
        ],
      ),
    );
  }
}
