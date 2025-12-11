import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../models/portfolio_data.dart';
import '../../../../widgets/section_title.dart';

class ExperienceSection extends StatelessWidget {
  final PortfolioData portfolio;

  const ExperienceSection({super.key, required this.portfolio});

  @override
  Widget build(BuildContext context) {
    final experiences = portfolio.experienceList;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          title: "Experience",
          subtitle: "Where I've worked.",
        ),
        Column(
          children: experiences.map((exp) {
            return Padding(
              padding:
              const EdgeInsets.only(bottom: AppConstants.spacingM),
              child: Card(
                child: Padding(
                  padding:
                  const EdgeInsets.all(AppConstants.spacingM),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 6,
                        height: 60,
                        decoration: BoxDecoration(
                          borderRadius:
                          BorderRadius.circular(AppConstants.radiusM),
                          gradient: LinearGradient(
                            colors: [
                              Theme.of(context).colorScheme.primary,
                              Theme.of(context).colorScheme.secondary,
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: AppConstants.spacingM),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              exp.role,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            Text('${exp.company} • ${exp.location}'),
                            Text(
                              '${exp.startDate} - ${exp.isPresent ? "Present" : exp.endDate}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            const SizedBox(
                                height: AppConstants.spacingS),
                            ...exp.responsibilities.map(
                                  (r) => Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('• '),
                                  Expanded(child: Text(r)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
