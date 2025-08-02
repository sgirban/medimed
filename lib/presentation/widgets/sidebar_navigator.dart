import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medimed/router.dart';
import 'package:medimed/theme/colours.dart';
import 'package:sidebarx/sidebarx.dart';

class SidebarNavigator extends ConsumerWidget {
  const SidebarNavigator({super.key, required SidebarXController controller})
    : _sidebarController = controller;

  final SidebarXController _sidebarController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SidebarX(
      controller: _sidebarController,
      theme: SidebarXTheme(
        margin: const EdgeInsets.all(8.0),
        padding: const EdgeInsets.all(3.0),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.black.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
        itemTextPadding: EdgeInsets.only(left: 30),
        selectedIconTheme: IconThemeData(color: Colors.white),
        selectedTextStyle: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
        selectedItemTextPadding: EdgeInsets.only(left: 30),
        itemDecoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
        selectedItemDecoration: BoxDecoration(
          color: tertiaryColour,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.28),
              blurRadius: 30,
            ),
          ],
        ),
      ),
      footerDivider: Divider(
        color: Colors.black.withValues(alpha: 0.1),
        height: 1,
      ),
      extendedTheme: const SidebarXTheme(
        width: 200,
        decoration: BoxDecoration(color: backgroundColor),
      ),
      items: [
        SidebarXItem(
          icon: CupertinoIcons.home,
          label: 'Acasă',
          onTap: () {
            router.go('/');
          },
        ),
        SidebarXItem(
          icon: CupertinoIcons.book,
          label: 'Mod învățare',
          onTap: () {
            router.go('/practice');
          },
        ),
        SidebarXItem(
          icon: CupertinoIcons.doc_text_search,
          label: 'Mod examen',
          onTap: () {
            router.go('/exam');
          },
        ),
      ],
    );
  }
}
