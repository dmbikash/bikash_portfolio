import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/responsive/breakpoints.dart';
import '../../core/theme/theme_notifier.dart';
import 'navbar_desktop.dart';
import 'navbar_mobile.dart';

typedef SectionScrollCallback = void Function(String sectionId);

class PortfolioNavbar extends StatelessWidget
    implements PreferredSizeWidget {
  final SectionScrollCallback onSectionSelected;

  const PortfolioNavbar({
    super.key,
    required this.onSectionSelected,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final themeNotifier = context.watch<ThemeNotifier>();

    final themeToggle = IconButton(
      icon: Icon(
        themeNotifier.mode == ThemeMode.dark
            ? Icons.light_mode
            : Icons.dark_mode,
      ),
      onPressed: themeNotifier.toggle,
    );

    if (Breakpoints.isMobile(width) || Breakpoints.isTablet(width)) {
      return NavbarMobile(
        onSectionSelected: onSectionSelected,
        themeToggle: themeToggle,
      );
    }
    return NavbarDesktop(
      onSectionSelected: onSectionSelected,
      themeToggle: themeToggle,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
