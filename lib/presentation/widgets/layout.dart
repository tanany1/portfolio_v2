import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../config/theme_manager.dart';
import '../../core/utils/social_links.dart';

Future<bool> openLink(BuildContext context, String url) async {
  try {
    if (await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication)) {
      return true;
    }
  } catch (error) {
    debugPrint('Link unavailable: $error');
  }
  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          url.startsWith('mailto:')
              ? 'Email app unavailable. Write to ${SocialLinks.email.substring(7)}.'
              : 'Unable to open this link.',
        ),
      ),
    );
  }
  return false;
}

class Section extends StatelessWidget {
  const Section({
    super.key,
    required this.builder,
    this.color,
    this.vertical = 0,
  });
  final Widget Function(double width) builder;
  final Color? color;
  final double vertical;
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    color: color,
    alignment: Alignment.topCenter,
    padding: EdgeInsets.symmetric(
      vertical: vertical,
      horizontal: math.min(80, MediaQuery.sizeOf(context).width * .056),
    ),
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 1280),
      child: LayoutBuilder(
        builder: (_, box) =>
            SizedBox(width: box.maxWidth, child: builder(box.maxWidth)),
      ),
    ),
  );
}

class Kicker extends StatelessWidget {
  const Kicker(this.text, {super.key, this.color});
  final String text;
  final Color? color;
  @override
  Widget build(BuildContext context) => Text(
    text.toUpperCase(),
    style: TextStyle(
      fontFamily: 'IBM Plex Mono',
      fontWeight: FontWeight.w500,
      color: color ?? context.colors.secondary,
      fontSize: MediaQuery.sizeOf(context).width < 650 ? 11.5 : 13,
      letterSpacing: .65,
      height: 1.4,
    ),
  );
}

class ActionButton extends StatelessWidget {
  const ActionButton(
    this.label,
    this.onPressed, {
    super.key,
    this.icon = Icons.north_east,
    this.accent = false,
  });
  final String label;
  final VoidCallback? onPressed;
  final IconData icon;
  final bool accent;
  @override
  Widget build(BuildContext context) => FilledButton(
    style: FilledButton.styleFrom(
      backgroundColor: accent ? vermilion : context.colors.onSurface,
      foregroundColor: accent ? ink : context.colors.surface,
      minimumSize: const Size(0, 52),
      padding: const EdgeInsets.symmetric(horizontal: 22),
    ),
    onPressed: onPressed,
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(width: 20),
        Icon(icon, size: 21),
      ],
    ),
  );
}

class Wordmark extends StatelessWidget {
  const Wordmark({super.key, required this.onTap});
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'My Portfolio',
              style: display(MediaQuery.sizeOf(context).width < 650 ? 23 : 30),
            ),
            const SizedBox(width: 5),
            const Padding(
              padding: EdgeInsets.only(top: 12),
              child: ColoredBox(
                color: vermilion,
                child: SizedBox.square(dimension: 7),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

enum Destination { home, work, about, contact, github }

class Header extends StatelessWidget implements PreferredSizeWidget {
  const Header({super.key, required this.changeMode, this.navigate});
  final ValueChanged<bool> changeMode;
  final ValueChanged<Destination>? navigate;
  @override
  Size get preferredSize => const Size.fromHeight(82);

  @override
  Widget build(BuildContext context) {
    final nav = navigate;
    final navigator = Navigator.of(context);
    final toggle = IconButton(
      tooltip: context.dark ? 'Switch to light mode' : 'Switch to dark mode',
      onPressed: () => changeMode(!context.dark),
      icon: Icon(
        context.dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
      ),
    );
    return Material(
      color: context.colors.surface,
      child: SafeArea(
        bottom: false,
        child: Section(
          builder: (width) => Container(
            height: 82,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: context.colors.onSurface),
              ),
            ),
            child: Row(
              children: [
                if (nav == null)
                  BackButton(onPressed: () => navigator.maybePop()),
                Flexible(
                  fit: FlexFit.tight,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Wordmark(
                      onTap: () {
                        if (nav != null) {
                          nav(Destination.home);
                        } else {
                          navigator.popUntil((r) => r.isFirst);
                        }
                      },
                    ),
                  ),
                ),
                if (nav == null) ...[
                  if (width > 490)
                    TextButton(
                      onPressed: () => openLink(context, SocialLinks.github),
                      child: const Text('GitHub'),
                    ),
                  toggle,
                ] else if (width < 775 ||
                    MediaQuery.textScalerOf(context).scale(16) > 20) ...[
                  toggle,
                  PopupMenuButton<Destination>(
                    tooltip: 'Menu',
                    icon: const Icon(Icons.menu),
                    onSelected: nav,
                    itemBuilder: (_) => [
                      for (final e in Destination.values)
                        PopupMenuItem(
                          value: e,
                          child: Text(switch (e) {
                            Destination.home => 'Home',
                            Destination.work => 'Work',
                            Destination.about => 'About',
                            Destination.contact => 'Contact',
                            Destination.github => 'GitHub',
                          }),
                        ),
                    ],
                  ),
                ] else ...[
                  TextButton(
                    onPressed: () => nav(Destination.work),
                    child: const Text('Work'),
                  ),
                  const SizedBox(width: 18),
                  TextButton(
                    onPressed: () => nav(Destination.about),
                    child: const Text('About'),
                  ),
                  const SizedBox(width: 18),
                  TextButton(
                    onPressed: () => nav(Destination.github),
                    child: const Text('GitHub'),
                  ),
                  const Spacer(),
                  toggle,
                  const SizedBox(width: 18),
                  ActionButton('Let’s talk', () => nav(Destination.contact)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ResumeLink extends StatelessWidget {
  const ResumeLink({super.key});
  @override
  Widget build(BuildContext context) => TextButton.icon(
    onPressed: () => openLink(context, SocialLinks.resume),
    iconAlignment: IconAlignment.end,
    icon: const Icon(Icons.north_east, size: 20),
    label: const Text('Resume'),
  );
}
