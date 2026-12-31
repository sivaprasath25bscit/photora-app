import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PhotoraStorage {
  PhotoraStorage._(this._prefs);

  static const String _bookmarksKey = 'photora_bookmarks';
  static const String _checklistKey = 'photora_checklist';
  static const String _themeModeKey = 'photora_theme_mode';

  final SharedPreferences _prefs;

  static Future<PhotoraStorage> load() async {
    final prefs = await SharedPreferences.getInstance();
    return PhotoraStorage._(prefs);
  }

  Set<String> getBookmarks() => (_prefs.getStringList(_bookmarksKey) ?? const []).toSet();

  Future<void> saveBookmarks(Set<String> ids) async {
    await _prefs.setStringList(_bookmarksKey, ids.toList()..sort());
  }

  Set<String> getCheckedItems() => (_prefs.getStringList(_checklistKey) ?? const []).toSet();

  Future<void> saveCheckedItems(Set<String> ids) async {
    await _prefs.setStringList(_checklistKey, ids.toList()..sort());
  }

  ThemeMode getThemeMode() {
    switch (_prefs.getString(_themeModeKey)) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    final value = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await _prefs.setString(_themeModeKey, value);
  }
}
