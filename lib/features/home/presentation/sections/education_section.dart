import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../models/portfolio_data.dart';
import '../../../../widgets/section_title.dart';

class EducationSection extends StatelessWidget {
  final PortfolioData portfolio;

  const EducationSection({super.key, required this.portfolio});

  @override
  Widget build(BuildContext context) {
    final educationList = portfolio.educationList;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          title: "Education",
          subtitle: "My academic background.",
        ),
        Column(
          children: educationList.map((edu) {
            return Padding(
              padding:
              const EdgeInsets.only(bottom: AppConstants.spacingM),
              child: Card(
                child: Padding(
                  padding:
                  const EdgeInsets.all(AppConstants.spacingM),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        edu.institution,
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text('${edu.degree} • ${edu.field}'),
                      Text('${edu.startYear} - ${edu.endYear}'),
                      if (edu.description != null &&
                          edu.description!.isNotEmpty) ...[
                        const SizedBox(
                            height: AppConstants.spacingS),
                        Text(edu.description!),
                      ],
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        )
      ],
    );
  }
}
