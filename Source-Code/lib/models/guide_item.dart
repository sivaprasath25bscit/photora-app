import 'package:material_ui/material_ui.dart';

enum GuideSection {
  rules('Rules', 'Photographic rules in India'),
  rights('Rights', 'Photographers\' legal rights'),
  privacy('Privacy', 'Privacy rules in public places'),
  street('Street', 'Street photography rules & ethics');

  const GuideSection(this.label, this.description);
  final String label;
  final String description;
}

enum RuleStatus {
  allowed('Allowed'),
  caution('Permit / Caution'),
  restricted('Restricted');

  const RuleStatus(this.label);
  final String label;
}

class GuideItem {
  const GuideItem({
    required this.id,
    required this.section,
    required this.category,
    required this.title,
    required this.summary,
    required this.details,
    required this.status,
    required this.icon,
    this.legalRef,
    this.dos = const [],
    this.donts = const [],
    this.tags = const [],
  });

  final String id;
  final GuideSection section;
  final String category;
  final String title;
  final String summary;
  final String details;
  final RuleStatus status;
  final IconData icon;
  final String? legalRef;
  final List<String> dos;
  final List<String> donts;
  final List<String> tags;

  bool matchesQuery(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return title.toLowerCase().contains(q) ||
        summary.toLowerCase().contains(q) ||
        details.toLowerCase().contains(q) ||
        category.toLowerCase().contains(q) ||
        (legalRef?.toLowerCase().contains(q) ?? false) ||
        tags.any((tag) => tag.toLowerCase().contains(q));
  }
}

class ChecklistItem {
  const ChecklistItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
  });

  final String id;
  final String title;
  final String subtitle;
  final String category;
}
