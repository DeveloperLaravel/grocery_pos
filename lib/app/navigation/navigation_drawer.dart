import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'navigation_items.dart';
import 'navigation_header.dart';

class StoreNavigationDrawer extends StatelessWidget {
  const StoreNavigationDrawer({super.key});
  @override
  Widget build(BuildContext context) => Drawer(
          child: SafeArea(
              child: ListView(
        children: [
          const StoreNavigationHeader(),
          for (final link in workspaceLinks)
            ListTile(
                leading: Icon(link.icon),
                title: Text(link.label),
                onTap: () {
                  final router = GoRouter.of(context);
                  Navigator.pop(context);
                  if (link.path == '/sales') {
                    router.go(link.path);
                  } else {
                    router.push(link.path);
                  }
                }),
        ],
      )));
}
