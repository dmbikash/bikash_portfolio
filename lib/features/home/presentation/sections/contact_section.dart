import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../models/portfolio_data.dart';
import '../../../../widgets/section_title.dart';

class ContactSection extends StatefulWidget {
  final PortfolioData portfolio;

  const ContactSection({super.key, required this.portfolio});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _email = '';
  String _message = '';

  @override
  Widget build(BuildContext context) {
    final info = widget.portfolio.globalInfo;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          title: "Contact",
          subtitle: "Let's build something together.",
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Email: ${info.email}'),
                  const SizedBox(height: 8),
                  Text('Location: ${info.location}'),
                  const SizedBox(height: 8),
                  const Text('Socials:'),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: info.socials.entries
                        .map((e) => ActionChip(
                      label: Text(e.key),
                      onPressed: () {
                        // Use url_launcher if you want to open
                      },
                    ))
                        .toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppConstants.spacingL),
            Expanded(
              child: Card(
                child: Padding(
                  padding:
                  const EdgeInsets.all(AppConstants.spacingM),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          decoration:
                          const InputDecoration(labelText: 'Name'),
                          onSaved: (v) => _name = v ?? '',
                          validator: (v) =>
                          (v == null || v.isEmpty) ? 'Required' : null,
                        ),
                        TextFormField(
                          decoration:
                          const InputDecoration(labelText: 'Email'),
                          onSaved: (v) => _email = v ?? '',
                          validator: (v) =>
                          (v == null || v.isEmpty) ? 'Required' : null,
                        ),
                        TextFormField(
                          decoration:
                          const InputDecoration(labelText: 'Message'),
                          maxLines: 4,
                          onSaved: (v) => _message = v ?? '',
                          validator: (v) =>
                          (v == null || v.isEmpty) ? 'Required' : null,
                        ),
                        const SizedBox(
                            height: AppConstants.spacingM),
                        Align(
                          alignment: Alignment.centerRight,
                          child: FilledButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                _formKey.currentState!.save();
                                // TODO: send to backend / email service
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content:
                                      Text('Message not wired yet.')),
                                );
                              }
                            },
                            child: const Text("Send"),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        )
      ],
    );
  }
}
