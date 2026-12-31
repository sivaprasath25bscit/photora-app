import '../models/guide_item.dart';
import 'checklist_data.dart';
import 'privacy_data.dart';
import 'rights_data.dart';
import 'rules_data.dart';
import 'street_data.dart';

abstract final class PhotoraData {
  static const List<GuideItem> rules = indianPhotographyRules;
  static const List<GuideItem> rights = photographerLegalRights;
  static const List<GuideItem> privacy = publicPrivacyRules;
  static const List<GuideItem> street = streetPhotographyRules;
  static const List<ChecklistItem> checklist = preShootChecklist;

  static List<GuideItem> get allItems => [
        ...rules,
        ...rights,
        ...privacy,
        ...street,
      ];

  static GuideItem? findById(String id) {
    for (final item in allItems) {
      if (item.id == id) return item;
    }
    return null;
  }

  static List<String> categoriesFor(List<GuideItem> items) {
    final seen = <String>{};
    final result = <String>['All'];
    for (final item in items) {
      if (seen.add(item.category)) {
        result.add(item.category);
      }
    }
    return result;
  }

  static List<GuideItem> featuredHighlights() => [
        rules[0],
        rules[1],
        rights[4],
        privacy[2],
        street[3],
      ];
}
