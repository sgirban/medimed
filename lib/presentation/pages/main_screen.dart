import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medimed/presentation/widgets/sidebar_navigator.dart';
import 'package:medimed/utilities/adaptive_utils.dart';
import 'package:sidebarx/sidebarx.dart';

class MainScreen extends ConsumerWidget {
  const MainScreen({
    super.key,
    required this.child,
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.scaffoldKey,
    required this.sidebarController,
  });

  final Widget child;
  final int selectedIndex;
  final Function(int) onDestinationSelected;
  final GlobalKey<ScaffoldState> scaffoldKey;
  final SidebarXController sidebarController;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      key: scaffoldKey,
      appBar: // AppBar
          context.isMobile
              ? AppBar(
                backgroundColor: Theme.of(context).colorScheme.primary,
                leading: IconButton(
                  onPressed: () {
                    /// Open the drawer on mobile devices.
                    scaffoldKey.currentState?.openDrawer();
                  },
                  icon: const Icon(Icons.menu),
                ),
              )
              : null,
      // Drawer
      drawer: SidebarNavigator(controller: sidebarController),
      body: Stack(
        children: [
          child,
          if (context.isDesktop || context.isTablet)
            SidebarNavigator(controller: sidebarController),
        ],
      ),
    );
  }
}
