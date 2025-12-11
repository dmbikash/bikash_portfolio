import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_constants.dart';
import '../../../models/portfolio_data.dart';
import '../../../repositories/portfolio_repository.dart';
import '../../../widgets/navbar/navbar.dart';
import '../../../widgets/responsive_container.dart';
import 'sections/landing_section.dart';
import 'sections/about_section.dart';
import 'sections/projects_section.dart';
import 'sections/experience_section.dart';
import 'sections/education_section.dart';
import 'sections/contact_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scrollController = ScrollController();

  final _landingKey = GlobalKey();
  final _aboutKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _experienceKey = GlobalKey();
  final _educationKey = GlobalKey();
  final _contactKey = GlobalKey();

  void _scrollToSection(String id) {
    final key = switch (id) {
      'landing' => _landingKey,
      'about' => _aboutKey,
      'projects' => _projectsKey,
      'experience' => _experienceKey,
      'education' => _educationKey,
      'contact' => _contactKey,
      _ => _landingKey,
    };

    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: AppConstants.animationNormal,
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final repo = context.read<PortfolioRepository>();
    final portfolio = repo.loadPortfolio();

    return Scaffold(
      appBar: PortfolioNavbar(onSectionSelected: _scrollToSection),
      drawer: Drawer(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 24),
          children: [
            const ListTile(
              title: Text(
                'Portfolio',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const Divider(),
            _drawerItem('Home', 'landing'),
            _drawerItem('About', 'about'),
            _drawerItem('Projects', 'projects'),
            _drawerItem('Experience', 'experience'),
            _drawerItem('Education', 'education'),
            _drawerItem('Contact', 'contact'),
          ],
        ),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            Container(
              key: _landingKey,
              padding: const EdgeInsets.symmetric(
                vertical: AppConstants.spacingXXL,
              ),
              child: ResponsiveContainer(
                child: LandingSection(portfolio: portfolio),
              ),
            ),
            Container(
              key: _aboutKey,
              padding: const EdgeInsets.symmetric(
                vertical: AppConstants.spacingXXL,
              ),
              child: ResponsiveContainer(
                child: AboutSection(portfolio: portfolio),
              ),
            ),
            Container(
              key: _projectsKey,
              padding: const EdgeInsets.symmetric(
                vertical: AppConstants.spacingXXL,
              ),
              child: ResponsiveContainer(
                child: ProjectsSection(portfolio: portfolio),
              ),
            ),
            Container(
              key: _experienceKey,
              padding: const EdgeInsets.symmetric(
                vertical: AppConstants.spacingXXL,
              ),
              child: ResponsiveContainer(
                child: ExperienceSection(portfolio: portfolio),
              ),
            ),
            Container(
              key: _educationKey,
              padding: const EdgeInsets.symmetric(
                vertical: AppConstants.spacingXXL,
              ),
              child: ResponsiveContainer(
                child: EducationSection(portfolio: portfolio),
              ),
            ),
            Container(
              key: _contactKey,
              padding: const EdgeInsets.symmetric(
                vertical: AppConstants.spacingXXL,
              ),
              child: ResponsiveContainer(
                child: ContactSection(portfolio: portfolio),
              ),
            ),
          ],
        ),
      ),
    );
  }

  ListTile _drawerItem(String label, String id) {
    return ListTile(
      title: Text(label),
      onTap: () {
        Navigator.pop(context);
        _scrollToSection(id);
      },
    );
  }
}
