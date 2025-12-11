import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../features/home/presentation/home_page.dart';
import '../../features/project_detail/presentation/project_detail_page.dart';
import '../../repositories/portfolio_repository.dart';

class AppRouter {
  static GoRouter createRouter() {
    return GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomePage(),
        ),
        GoRoute(
          path: '/project/:id',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            final repo = context.read<PortfolioRepository>();
            final project = repo.getProjectById(id);
            return ProjectDetailPage(project: project);
          },
        ),
      ],
    );
  }
}
