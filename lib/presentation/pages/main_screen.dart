import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medimed/presentation/widgets/sidebar_navigator.dart';
import 'package:medimed/utilities/adaptive_utils.dart';
import 'package:sidebarx/sidebarx.dart';

class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final sidebarController = SidebarXController(
    selectedIndex: 0,
    extended: true,
  );
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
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
      body: Row(
        children: [
          if (context.isDesktop || context.isTablet)
            SidebarNavigator(controller: sidebarController),
          Expanded(child: widget.child),
        ],
      ),
    );
  }
}
