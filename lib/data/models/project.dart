class Project {
  const Project({
    required this.slug,
    required this.name,
    required this.category,
    required this.description,
    required this.tags,
    required this.features,
    this.repository,
    this.cover,
  });
  final String slug, name, category, description;
  final List<String> tags, features;
  final String? repository;
  final ({String caption, String label, int order})? cover;
  String get artwork => 'assets/covers/$slug.svg';

  bool matches(String query) => [
    name,
    category,
    ...tags,
    description,
  ].join(' ').toLowerCase().contains(query.trim().toLowerCase());
}
