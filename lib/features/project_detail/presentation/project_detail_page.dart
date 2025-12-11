import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../../core/constants/app_constants.dart';
import '../../../models/project.dart';
import '../../../widgets/responsive_container.dart';

class ProjectDetailPage extends StatelessWidget {
  final Project? project;

  const ProjectDetailPage({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    if (project == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Project')),
        body: const Center(child: Text('Project not found')),
      );
    }

    final p = project!;
    return Scaffold(
      appBar: AppBar(title: Text(p.title)),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          child: Padding(
            padding: const EdgeInsets.symmetric(
                vertical: AppConstants.spacingXL),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  p.title,
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: AppConstants.spacingM),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children:
                  p.techStack.map((t) => Chip(label: Text(t))).toList(),
                ),
                const SizedBox(height: AppConstants.spacingL),
                Text(p.longDescription),
                const SizedBox(height: AppConstants.spacingL),
                _ImagesGallery(images: p.images),
                const SizedBox(height: AppConstants.spacingM),
                if (p.link != null && p.link!.isNotEmpty)
                  FilledButton(
                    onPressed: () =>
                        launchUrlString(p.link!, mode: LaunchMode.externalApplication),
                    child: const Text("View project"),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ImagesGallery extends StatefulWidget {
  final List<String> images;

  const _ImagesGallery({required this.images});

  @override
  State<_ImagesGallery> createState() => _ImagesGalleryState();
}

class _ImagesGalleryState extends State<_ImagesGallery> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final hasImages = widget.images.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: ClipRRect(
            borderRadius:
            BorderRadius.circular(AppConstants.radiusM),
            child: hasImages
                ? Stack(
              children: [
                Positioned.fill(
                  child: Image.network(
                    widget.images[_index],
                    fit: BoxFit.cover,
                    errorBuilder: (context, _, __) => Image.asset(
                      'assets/images/placeholder.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                if (widget.images.length > 1)
                  Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                      icon: const Icon(Icons.chevron_right),
                      onPressed: () {
                        setState(() {
                          _index =
                              (_index + 1) % widget.images.length;
                        });
                      },
                    ),
                  ),
                if (widget.images.length > 1)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(Icons.chevron_left),
                      onPressed: () {
                        setState(() {
                          _index =
                              (_index - 1 + widget.images.length) %
                                  widget.images.length;
                        });
                      },
                    ),
                  ),
              ],
            )
                : Image.asset(
              'assets/images/placeholder.png',
              fit: BoxFit.cover,
            ),
          ),
        ),
        if (hasImages && widget.images.length > 1)
          Padding(
            padding:
            const EdgeInsets.only(top: AppConstants.spacingS),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(widget.images.length, (i) {
                final selected = i == _index;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: selected ? 10 : 6,
                  height: selected ? 10 : 6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: selected
                        ? Theme.of(context).colorScheme.primary
                        : Colors.grey,
                  ),
                );
              }),
            ),
          ),
      ],
    );
  }
}
