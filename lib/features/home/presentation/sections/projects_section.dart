import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../models/portfolio_data.dart';
import '../../../../widgets/section_title.dart';

class ProjectsSection extends StatelessWidget {
  final PortfolioData portfolio;

  const ProjectsSection({super.key, required this.portfolio});

  @override
  Widget build(BuildContext context) {
    final projects = portfolio.projects;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          title: "Projects",
          subtitle: "A selection of my work.",
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            int crossAxisCount = 1;
            if (Breakpoints.isMobile(width)) {
              crossAxisCount = 1;
            } else if (Breakpoints.isTablet(width)) {
              crossAxisCount = 2;
            } else {
              crossAxisCount = 3;
            }

            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                mainAxisExtent: 260,
                crossAxisSpacing: AppConstants.spacingM,
                mainAxisSpacing: AppConstants.spacingM,
              ),
              itemCount: projects.length,
              itemBuilder: (context, index) {
                final project = projects[index];
                return _ProjectCard(projectId: project.id, portfolio: portfolio);
              },
            );
          },
        ),
      ],
    );
  }
}

class _ProjectCard extends StatefulWidget {
  final String projectId;
  final PortfolioData portfolio;

  const _ProjectCard({
    required this.projectId,
    required this.portfolio,
  });

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final project = widget.portfolio.projects
        .firstWhere((p) => p.id == widget.projectId);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedScale(
        scale: _hovered ? 1.02 : 1.0,
        duration: AppConstants.animationFast,
        child: AnimatedContainer(
          duration: AppConstants.animationFast,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppConstants.radiusM),
            boxShadow: _hovered
                ? [
              BoxShadow(
                blurRadius: 18,
                offset: const Offset(0, 12),
                color: Colors.black.withOpacity(0.18),
              ),
            ]
                : [],
          ),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.spacingM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(project.title,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(
                    project.shortDescription,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: project.techStack
                        .map((t) => Chip(label: Text(t)))
                        .toList(),
                  ),
                  const Spacer(),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: TextButton(
                      onPressed: () =>
                          GoRouter.of(context).go('/project/${project.id}'),
                      child: const Text("View details"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
