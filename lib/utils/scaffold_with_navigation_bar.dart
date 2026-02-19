import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kochi/features/authentication/data/auth_repository.dart';

class ScaffoldWithNavigationBar extends ConsumerWidget {
  const ScaffoldWithNavigationBar({
    super.key,
    required this.body,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });
  final Widget body;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAdminUser =
        ref.watch(isCurrentUserAdminProvider).value ?? false; // nice

    // Map the selected index for display
    int displayIndex = selectedIndex;

    // For admin users, the navigation items are: Home (0), Add (2), Profile (3)
    // For regular users, the navigation items are: Home (0), MyJobs (1), Profile (3)
    if (isAdminUser) {
      // For admin users, map router index to display index
      if (selectedIndex == 2) displayIndex = 1; // Add -> position 1
      if (selectedIndex == 3) displayIndex = 2; // Profile -> position 2
    } else {
      // For regular users, map router index to display index
      if (selectedIndex == 3) displayIndex = 2; // Profile -> position 2
    }

    return Scaffold(
      body: body,
      bottomNavigationBar: SizedBox(
        height: 90,
        child: NavigationBar(
          selectedIndex: displayIndex,
          destinations: [
            NavigationDestination(label: 'Home', icon: Icon(Icons.home)),
            isAdminUser
                ? NavigationDestination(
                    label: 'My jobs',
                    icon: Icon(Icons.work_history_outlined),
                  )
                : NavigationDestination(
                    label: 'My jobs',
                    icon: Icon(Icons.work),
                  ),
            // NavigationDestination(label: 'saved', icon: Icon(Icons.bookmark)),
            NavigationDestination(label: 'Profile', icon: Icon(Icons.person)),
          ],
          onDestinationSelected: (index) {
            // Map the navigation bar index to the actual router branch index
            int routerIndex = index;

            if (isAdminUser) {
              // For admin users: Home (0), Add (2), Profile (3)
              if (index == 1) routerIndex = 2; // Add button -> router index 2
              if (index == 2) routerIndex = 3; // Profile -> router index 3
            } else {
              // For regular users: Home (0), MyJobs (1), Profile (3)
              if (index == 2) routerIndex = 3; // Profile -> router index 3
            }

            onDestinationSelected(routerIndex);
          },
        ),
      ),
    );
  }
}
