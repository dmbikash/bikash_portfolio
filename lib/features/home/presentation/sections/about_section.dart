import 'package:flutter/material.dart';

import '../../../../models/portfolio_data.dart';
import '../../../../widgets/section_title.dart';
import '../../../../widgets/chip_list.dart';

class AboutSection extends StatelessWidget {
  final PortfolioData portfolio;

  const AboutSection({super.key, required this.portfolio});

  @override
  Widget build(BuildContext context) {
    final about = portfolio.about;
    final info = portfolio.globalInfo;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          title: "About Me",
          subtitle: "Who I am and what I do.",
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                about.aboutText,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Location: ${info.location}"),
                  const SizedBox(height: 8),
                  Text("Email: ${info.email}"),
                  const SizedBox(height: 8),
                  const Text("Skills:"),
                  const SizedBox(height: 8),
                  ChipList(items: about.skills),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
