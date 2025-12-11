import 'package:flutter/material.dart';

class NavbarDesktop extends StatelessWidget {
  final void Function(String) onSectionSelected;
  final Widget themeToggle;

  const NavbarDesktop({
    super.key,
    required this.onSectionSelected,
    required this.themeToggle,
  });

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
      centerTitle: false,
      title: const Text('Portfolio'),
      actions: [
        ...items.map((item) {
          return TextButton(
            onPressed: () => onSectionSelected(item.$2),
            child: Text(item.$1),
          );
        }),
        themeToggle,
        const SizedBox(width: 8),
      ],
    );
  }
}
