import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../config/theme_manager.dart';
import '../../core/utils/app_constants.dart';
import '../../data/models/project.dart';
import '../widgets/layout.dart';

class _Artwork extends StatelessWidget {
  const _Artwork(this.project);
  final Project project;
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: AspectRatio(
      aspectRatio: 624 / 390,
      child: SvgPicture.asset(
        project.artwork,
        fit: BoxFit.cover,
        excludeFromSemantics: true,
      ),
    ),
  );
}

class ProjectCard extends StatelessWidget {
  const ProjectCard(this.project, {super.key});
  final Project project;
  @override
  Widget build(BuildContext context) {
    final cover = project.cover!;
    final narrow = MediaQuery.sizeOf(context).width < 950;
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => Navigator.pushNamed(context, '/projects/${project.slug}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Artwork(project),
          SizedBox(height: narrow ? 16 : 24),
          Kicker(
            '0${cover.order}  /  ${cover.label}',
            color: context.colors.onSurfaceVariant,
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(project.name, style: display(narrow ? 27 : 37)),
              ),
              Icon(Icons.north_east, size: narrow ? 26 : 34),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            cover.caption,
            style: body(narrow ? 15 : 18, context.colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class ProjectIndex extends StatefulWidget {
  const ProjectIndex({super.key, required this.changeMode});
  final ValueChanged<bool> changeMode;
  @override
  State<ProjectIndex> createState() => _ProjectIndexState();
}

class _ProjectIndexState extends State<ProjectIndex> {
  final search = TextEditingController();
  String? category;
  bool ascending = true;
  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results =
        projects
            .where(
              (p) =>
                  (category == null || category == p.category) &&
                  p.matches(search.text),
            )
            .toList()
          ..sort(
            (a, b) =>
                a.name.toLowerCase().compareTo(b.name.toLowerCase()) *
                (ascending ? 1 : -1),
          );
    final subtle = context.colors.onSurfaceVariant;
    return Scaffold(
      appBar: Header(changeMode: widget.changeMode),
      body: SingleChildScrollView(
        child: Section(
          vertical: 48,
          builder: (width) {
            final narrow = width < 740;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Kicker(
                  'Work  /  ${results.length} ${results.length == 1 ? "project" : "projects"}',
                ),
                const SizedBox(height: 20),
                Text('Project index', style: display(narrow ? 45 : 86)),
                const SizedBox(height: 36),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  runSpacing: 12,
                  spacing: 16,
                  children: [
                    SizedBox(
                      width: narrow ? width : 320,
                      child: TextField(
                        controller: search,
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          labelText: 'Search projects',
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: search.text.isEmpty
                              ? null
                              : IconButton(
                                  tooltip: 'Clear search',
                                  icon: const Icon(Icons.close),
                                  onPressed: () => setState(search.clear),
                                ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: category ?? 'All categories',
                        items: [
                          for (final c in [
                            'All categories',
                            ...projectCategories,
                          ])
                            DropdownMenuItem(value: c, child: Text(c)),
                        ],
                        onChanged: (value) => setState(
                          () => category = value == 'All categories'
                              ? null
                              : value,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      iconAlignment: IconAlignment.end,
                      onPressed: () => setState(() => ascending = !ascending),
                      label: Text(ascending ? 'Name A–Z' : 'Name Z–A'),
                      icon: Icon(
                        ascending ? Icons.arrow_downward : Icons.arrow_upward,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 26),
                if (results.isEmpty) ...[
                  const Text('No projects match this search.'),
                  TextButton(
                    onPressed: () => setState(() {
                      search.clear();
                      category = null;
                    }),
                    child: const Text('Reset filters'),
                  ),
                ],
                for (final (index, p) in results.indexed) ...[
                  const Divider(height: 1),
                  InkWell(
                    onTap: () =>
                        Navigator.pushNamed(context, '/projects/${p.slug}'),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 23),
                      child: Row(
                        children: [
                          if (!narrow)
                            SizedBox(
                              width: 58,
                              child: Kicker(
                                (index + 1).toString().padLeft(2, '0'),
                                color: subtle,
                              ),
                            ),
                          Expanded(
                            flex: 5,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(p.name, style: display(narrow ? 21 : 26)),
                                if (narrow) ...[
                                  const SizedBox(height: 8),
                                  Kicker(p.category, color: subtle),
                                ],
                              ],
                            ),
                          ),
                          if (!narrow) ...[
                            Expanded(
                              flex: 3,
                              child: Kicker(p.category, color: subtle),
                            ),
                            Expanded(
                              flex: 5,
                              child: Text(
                                p.tags.take(3).join(', '),
                                style: body(16, subtle),
                              ),
                            ),
                          ],
                          const SizedBox(width: 15),
                          const Icon(Icons.north_east),
                        ],
                      ),
                    ),
                  ),
                ],
                const Divider(height: 1),
                const SizedBox(height: 22),
                Builder(
                  builder: (context) => TextButton.icon(
                    onPressed: () => Scrollable.of(context).position.animateTo(
                      0,
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeOut,
                    ),
                    icon: const Icon(Icons.arrow_upward),
                    label: const Text('Back to top'),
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

class ProjectView extends StatelessWidget {
  const ProjectView({
    super.key,
    required this.project,
    required this.changeMode,
  });
  final Project project;
  final ValueChanged<bool> changeMode;
  @override
  Widget build(BuildContext context) {
    final p = project;
    final next = projects[(projects.indexOf(p) + 1) % projects.length];
    return Scaffold(
      appBar: Header(changeMode: changeMode),
      body: SingleChildScrollView(
        child: Section(
          vertical: 40,
          builder: (width) {
            final narrow = width < 780;
            final intro = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Kicker(p.cover?.label ?? p.category),
                const SizedBox(height: 18),
                Text(p.name, style: display(narrow ? 46 : 74)),
                const SizedBox(height: 26),
                Text(p.description, style: body(narrow ? 18 : 23)),
                const SizedBox(height: 20),
                Text(
                  p.tags.join('  ·  '),
                  style: body(16, context.colors.onSurfaceVariant),
                ),
                if (p.repository != null) ...[
                  const SizedBox(height: 24),
                  ActionButton(
                    'View on GitHub',
                    () => openLink(context, p.repository!),
                  ),
                ],
              ],
            );
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextButton.icon(
                  onPressed: () {
                    // Reuse the directory route (and its filter state) when it is already open.
                    final navigator = Navigator.of(context);
                    navigator.popUntil(
                      (route) =>
                          route.settings.name == '/projects' || route.isFirst,
                    );
                    if (!navigator.canPop()) {
                      navigator.pushNamed('/projects');
                    }
                  },
                  label: const Text('All projects'),
                  icon: const Icon(Icons.arrow_back),
                ),
                const SizedBox(height: 30),
                if (p.cover == null)
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 900),
                    child: intro,
                  )
                else if (narrow) ...[
                  intro,
                  const SizedBox(height: 32),
                  _Artwork(p),
                ] else
                  Row(
                    children: [
                      Expanded(child: intro),
                      const SizedBox(width: 50),
                      Expanded(child: _Artwork(p)),
                    ],
                  ),
                const Divider(height: 90),
                const Kicker('Key features'),
                const SizedBox(height: 24),
                for (final (index, item) in p.features.indexed)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 28),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: narrow ? 42 : 100,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 5),
                            child: Kicker('0${index + 1}'),
                          ),
                        ),
                        Expanded(
                          child: Text(item, style: body(narrow ? 17 : 22)),
                        ),
                      ],
                    ),
                  ),
                const Divider(height: 48),
                InkWell(
                  onTap: () => Navigator.pushReplacementNamed(
                    context,
                    '/projects/${next.slug}',
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Row(
                      children: [
                        const Kicker('Next project'),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            next.name,
                            style: display(narrow ? 20 : 30),
                            textAlign: TextAlign.end,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Icon(Icons.arrow_forward),
                      ],
                    ),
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
