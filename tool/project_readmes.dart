import 'dart:io';
import 'package:portfolio/core/utils/app_constants.dart';

// The public catalog is the source for both the site and its README files.
void main(List<String> args) {
  final checking = args.contains('--check');
  void emit(String path, String text) {
    final file = File(path);
    if (checking) {
      if (!file.existsSync() ||
          file.readAsStringSync().replaceAll('\r\n', '\n') != text) {
        stderr.writeln('Out of date: $path');
        exitCode = 1;
      }
    } else {
      file.parent.createSync(recursive: true);
      file.writeAsStringSync(text);
    }
  }

  final index = StringBuffer('# Project directory\n\n');
  for (final category in projectCategories) {
    index.writeln('## $category\n');
    final group = projects.where((p) => p.category == category).toList()
      ..sort((a, b) => a.name.compareTo(b.name));
    for (final project in group) {
      final path = '${project.slug}/README.md';
      index.writeln('- [${project.name}]($path)');
      final doc = StringBuffer('# ${project.name}\n\n')
        ..writeln(project.description)
        ..writeln('\n## Key features\n');
      for (final feature in project.features) {
        doc.writeln('- $feature');
      }
      doc.writeln('\n## Technology and topics\n\n${project.tags.join(', ')}');
      if (project.repository != null) {
        doc.writeln('\n[View source on GitHub](${project.repository})');
      }
      doc.writeln('\n[All projects](../README.md)');
      emit('projects/$path', doc.toString());
    }
    index.writeln();
  }
  emit('projects/README.md', '${index.toString().trimRight()}\n');
  stdout.writeln('${projects.length} project descriptions');
}
