import 'package:flutter/material.dart';
import '../../config/theme_manager.dart';
import '../../core/utils/social_links.dart';
import 'layout.dart';

class Contact extends StatelessWidget {
  const Contact({super.key, required this.backToTop});
  final VoidCallback backToTop;
  static const links = {
    'GitHub': SocialLinks.github,
    'LinkedIn': SocialLinks.linkedin,
    'Instagram': SocialLinks.instagram,
    'Facebook': SocialLinks.facebook,
  };
  @override
  Widget build(BuildContext context) {
    final theme = portfolioTheme(Brightness.dark);
    return Theme(
      data: theme,
      child: Material(
        color: context.dark ? const Color(0xff10110e) : ink,
        child: Section(
          builder: (width) {
            final narrow = width < 820;
            final intro = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Kicker('03  /  Contact', color: vermilion),
                const SizedBox(height: 30),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text('Let’s talk.', style: display(narrow ? 65 : 106)),
                ),
                const SizedBox(height: 26),
                InkWell(
                  onTap: () => openLink(context, SocialLinks.email),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      SocialLinks.email.substring(7),
                      style: body(narrow ? 20 : 26),
                    ),
                  ),
                ),
                const SizedBox(height: 26),
                Wrap(
                  spacing: 10,
                  children: [
                    for (final link in links.entries)
                      TextButton(
                        onPressed: () => openLink(context, link.value),
                        child: Text(link.key),
                      ),
                  ],
                ),
              ],
            );
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: narrow ? 48 : 80),
                if (narrow) ...[
                  intro,
                  const SizedBox(height: 32),
                  const _ContactForm(),
                ] else
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: intro),
                      const SizedBox(width: 50),
                      const Expanded(child: _ContactForm()),
                    ],
                  ),
                SizedBox(height: narrow ? 40 : 80),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(child: Wordmark(onTap: backToTop)),
                      TextButton.icon(
                        iconAlignment: IconAlignment.end,
                        onPressed: backToTop,
                        icon: const Icon(Icons.arrow_upward),
                        label: const Text('Back to top'),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ContactForm extends StatefulWidget {
  const _ContactForm();
  @override
  State<_ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<_ContactForm> {
  final form = GlobalKey<FormState>();
  final fields = ['Your name', 'Email address', 'Subject', 'Message'];
  final values = List.filled(4, '');
  bool opening = false;
  Future<void> submit() async {
    if (!form.currentState!.validate()) return;
    form.currentState!.save();
    setState(() => opening = true);
    final [name, email, subject, message] = values;
    final title = subject.isEmpty ? 'Portfolio inquiry from $name' : subject;
    final content = 'Name: $name\nEmail: $email\n\n$message';
    await openLink(
      context,
      '${SocialLinks.email}?subject=${Uri.encodeComponent(title)}&body=${Uri.encodeComponent(content)}',
    );
    if (mounted) setState(() => opening = false);
  }

  @override
  Widget build(BuildContext context) => Form(
    key: form,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (index, field) in fields.indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: TextFormField(
              decoration: InputDecoration(
                labelText: field,
                alignLabelWithHint: true,
              ),
              keyboardType: index == 1
                  ? TextInputType.emailAddress
                  : index == 3
                  ? TextInputType.multiline
                  : TextInputType.text,
              maxLines: index == 3 ? 4 : 1,
              onSaved: (v) => values[index] = v!.trim(),
              validator: (v) {
                final text = v?.trim() ?? '';
                if (index != 2 && text.isEmpty) {
                  return 'Please fill in this field.';
                }
                if (index == 1 &&
                    !RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(text)) {
                  return 'Enter a valid email address.';
                }
                return null;
              },
            ),
          ),
        const SizedBox(height: 12),
        ActionButton('Send message', opening ? null : submit, accent: true),
        const SizedBox(height: 14),
        Text(
          'Opens your email app to review and send.',
          style: body(14, context.colors.onSurfaceVariant),
        ),
      ],
    ),
  );
}
