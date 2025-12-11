import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../models/portfolio_data.dart';
import '../../../../widgets/primary_button.dart';
import '../../../../core/responsive/breakpoints.dart';

class LandingSection extends StatelessWidget {
  final PortfolioData portfolio;

  const LandingSection({super.key, required this.portfolio});

  @override
  Widget build(BuildContext context) {
    final info = portfolio.globalInfo;
    final cvUrl = portfolio.cvConfig.cvUrl;
    final width = MediaQuery.sizeOf(context).width;

    final isMobile = Breakpoints.isMobile(width);

    return LayoutBuilder(
      builder: (context, constraints) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: isMobile ? 0 : 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Hi, I'm ${info.name}",
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spacingM),
                  Text(
                    info.role,
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: Theme.of(context).colorScheme.primary),
                  ),
                  const SizedBox(height: AppConstants.spacingM),
                  Text(
                    info.tagline,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: AppConstants.spacingL),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      PrimaryButton(
                        label: "View Projects",
                        onPressed: () =>
                            GoRouter.of(context).go('/#projects'), // or scroll
                      ),
                      OutlinedButton(
                        onPressed: () => launchUrlString(cvUrl,
                            mode: LaunchMode.externalApplication),
                        child: const Text("Download CV"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (!isMobile) const SizedBox(width: AppConstants.spacingL),
            if (!isMobile)
              Expanded(
                flex: 1,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: ClipRRect(
                    borderRadius:
                    BorderRadius.circular(AppConstants.radiusL),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Theme.of(context).colorScheme.primary,
                              Theme.of(context).colorScheme.secondary,
                            ],
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(
                                AppConstants.radiusL),
                            child: Image.network(
                              info.profileImageUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (context, _, __) => Image.asset(
                                'assets/images/placeholder.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
