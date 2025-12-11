import 'package:flutter/material.dart';

class NavbarMobile extends StatefulWidget {
  final void Function(String) onSectionSelected;
  final Widget themeToggle;

  const NavbarMobile({
    super.key,
    required this.onSectionSelected,
    required this.themeToggle,
  });

  @override
  State<NavbarMobile> createState() => _NavbarMobileState();
}

class _NavbarMobileState extends State<NavbarMobile> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final items = [
      ('Home', 'landing'),
      ('About', 'about'),
      ('Projects', 'projects'),
      ('Experience', 'experience'),
      ('Education', 'education'),
      ('Contact', 'contact'),
    ];

    return AppBar(
      title: const Text('Portfolio'),
      leading: IconButton(
        icon: const Icon(Icons.menu),
        onPressed: () => Scaffold.maybeOf(context)?.openDrawer(),
      ),
      actions: [
        widget.themeToggle,
      ],
      bottom: PreferredSize(
        preferredSize: Size.zero,
        child: Builder(builder: (context) {
          // Drawer defined in HomePage using same items
          return const SizedBox.shrink();
        }),
      ),
    );
  }
}
