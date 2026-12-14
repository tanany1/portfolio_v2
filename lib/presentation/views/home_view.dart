import 'package:flutter/material.dart';
import '../../config/theme_manager.dart';
import '../../core/utils/app_constants.dart';
import '../../core/utils/social_links.dart';
import '../widgets/layout.dart';
import '../widgets/contact.dart';
import 'project_views.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key, required this.changeMode});
  final ValueChanged<bool> changeMode;
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final anchors = {for (final d in Destination.values) d: GlobalKey()};
  final scroll = ScrollController();
  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }

  void navigate(Destination d) {
    if (d == Destination.github) {
      openLink(context, SocialLinks.github);
      return;
    }
    final target = anchors[d]?.currentContext;
    if (target != null) {
      Scrollable.ensureVisible(
        target,
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 430),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: Header(changeMode: widget.changeMode, navigate: navigate),
    body: SingleChildScrollView(
      controller: scroll,
      child: Column(
        children: [
          Section(
            key: anchors[Destination.home],
            builder: (width) => _Intro(width, () => navigate(Destination.work)),
          ),
          Section(
            key: anchors[Destination.work],
            builder: (width) => _Work(width),
          ),
          Section(
            key: anchors[Destination.about],
            color: context.colors.surfaceContainer,
            builder: (width) => _About(width),
          ),
          Contact(
            key: anchors[Destination.contact],
            backToTop: () => navigate(Destination.home),
          ),
        ],
      ),
    ),
  );
}

class _Intro extends StatelessWidget {
  const _Intro(this.width, this.onWork);
  final double width;
  final VoidCallback onWork;
  @override
  Widget build(BuildContext context) {
    final narrow = width < 760;
    final fg = context.colors.onSurface;
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const ColoredBox(
              color: vermilion,
              child: SizedBox.square(dimension: 10),
            ),
            const SizedBox(width: 12),
            Expanded(child: Kicker('Software developer', color: fg)),
          ],
        ),
        SizedBox(height: narrow ? 20 : 34),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text('Ahmed\nMohamed Ali', style: display(narrow ? 78 : 117)),
        ),
        SizedBox(height: narrow ? 23 : 32),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: Text(
            'I build Flutter apps, AI tools and interactive experiences for phones, desktops and connected devices.',
            style: body(
              narrow ? 17 : (width * .019).clamp(18, 24),
              context.colors.onSurfaceVariant,
            ),
          ),
        ),
        SizedBox(height: narrow ? 28 : 40),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: narrow ? 12 : 30,
          runSpacing: 8,
          children: [
            ActionButton('View work', onWork, icon: Icons.arrow_downward),
            const ResumeLink(),
          ],
        ),
      ],
    );
    final portrait = AspectRatio(
      aspectRatio: narrow ? 1 : 524 / 556,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: ColoredBox(
          color: context.dark
              ? const Color(0xff343530)
              : const Color(0xffeae8e0),
          child: LayoutBuilder(
            builder: (_, box) => Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: box.maxWidth * .866,
                  height: box.maxWidth * .866,
                  decoration: const BoxDecoration(
                    color: vermilion,
                    shape: BoxShape.circle,
                  ),
                ),
                Positioned(
                  top: -box.maxWidth * .074,
                  left: -box.maxWidth * .007,
                  child: Image.asset(
                    'assets/images/dev_img.png',
                    width: box.maxWidth * 1.065,
                    semanticLabel: 'Ahmed Mohamed Ali',
                  ),
                ),
                for (final pos in [
                  Alignment.topLeft,
                  Alignment.topRight,
                  Alignment.bottomLeft,
                  Alignment.bottomRight,
                ])
                  Align(
                    alignment: pos,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Icon(
                        Icons.add,
                        size: 20,
                        color: pos.y > 0 ? paper : fg,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
    return Container(
      padding: EdgeInsets.symmetric(vertical: narrow ? 34 : 60),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: fg)),
      ),
      child: narrow
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                content,
                const SizedBox(height: 34),
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 470),
                    child: portrait,
                  ),
                ),
              ],
            )
          : Row(
              children: [
                Expanded(child: content),
                SizedBox(width: width * .05),
                SizedBox(width: width * .41, child: portrait),
              ],
            ),
    );
  }
}

class _Work extends StatelessWidget {
  const _Work(this.width);
  final double width;
  @override
  Widget build(BuildContext context) {
    final narrow = width < 695;
    void all() => Navigator.pushNamed(context, '/projects');
    final title = 'All ${projects.length} projects';
    return Padding(
      padding: EdgeInsets.symmetric(vertical: narrow ? 44 : 82),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Kicker('01  /  Projects'),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      'Selected work',
                      style: display(narrow ? 46 : 76),
                    ),
                  ),
                ),
              ),
              if (!narrow)
                TextButton.icon(
                  onPressed: all,
                  iconAlignment: IconAlignment.end,
                  icon: const Icon(Icons.north_east),
                  label: Text(title),
                ),
            ],
          ),
          SizedBox(height: narrow ? 32 : 54),
          Wrap(
            spacing: 32,
            runSpacing: narrow ? 38 : 58,
            children: [
              for (final p in selectedProjects)
                SizedBox(
                  width: narrow ? width : (width - 32) / 2,
                  child: ProjectCard(p),
                ),
            ],
          ),
          if (narrow) ...[
            const SizedBox(height: 34),
            Center(child: ActionButton(title, all)),
          ],
        ],
      ),
    );
  }
}

class _About extends StatelessWidget {
  const _About(this.width);
  final double width;
  static const skills = {
    'Apps': 'Flutter, Dart, BLoC, Hive',
    'Web': 'React, TypeScript, Node.js',
    'Data': 'Firebase, PostgreSQL, REST APIs',
    'Hardware': 'NFC, LiDAR, ESP32, Web Serial',
    'AI & vision': 'Gemini, OpenCV, Tesseract.js',
    'Tools': 'Git, Figma, Postman, Android Studio',
  };
  @override
  Widget build(BuildContext context) {
    final narrow = width < 800;
    final intro = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Kicker('02  /  About'),
        const SizedBox(height: 18),
        Text('About me', style: display(narrow ? 44 : 70)),
        const SizedBox(height: 30),
        Text(
          'I build apps and the systems around them. Sometimes that means a booking flow on a phone. Sometimes it means turning a page on an LED wall with a wave of your hand.',
          style: body(narrow ? 17 : 23),
        ),
        const SizedBox(height: 20),
        const ResumeLink(),
      ],
    );
    final list = Column(
      children: [
        for (final skill in skills.entries) ...[
          const Divider(height: 1),
          Padding(
            padding: EdgeInsets.symmetric(vertical: narrow ? 18 : 23),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 1,
                  child: Text(
                    skill.key,
                    style: body(
                      narrow ? 15 : 20,
                    ).copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    skill.value,
                    style: body(
                      narrow ? 14 : 18,
                      context.colors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        const Divider(height: 1),
      ],
    );
    return Padding(
      padding: EdgeInsets.symmetric(vertical: narrow ? 44 : 84),
      child: narrow
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [intro, const SizedBox(height: 26), list],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: intro),
                SizedBox(width: width * .1),
                Expanded(child: list),
              ],
            ),
    );
  }
}
