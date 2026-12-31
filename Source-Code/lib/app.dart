import 'package:material_ui/material_ui.dart';

import 'data/photora_data.dart';
import 'models/guide_item.dart';
import 'screens/guide_list_screen.dart';
import 'screens/home_screen.dart';
import 'screens/saved_screen.dart';
import 'screens/street_privacy_screen.dart';
import 'services/photora_storage.dart';
import 'theme/app_theme.dart';

class PhotoraApp extends StatefulWidget {
  const PhotoraApp({super.key, this.storage});

  final PhotoraStorage? storage;

  @override
  State<PhotoraApp> createState() => _PhotoraAppState();
}

class _PhotoraAppState extends State<PhotoraApp> {
  late ThemeMode _themeMode;
  late Set<String> _bookmarks;
  late Set<String> _checkedItems;
  int _selectedIndex = 0;
  GuideSection _streetMode = GuideSection.privacy;

  @override
  void initState() {
    super.initState();
    _themeMode = widget.storage?.getThemeMode() ?? ThemeMode.system;
    _bookmarks = widget.storage?.getBookmarks() ?? <String>{};
    _checkedItems = widget.storage?.getCheckedItems() ?? <String>{};
  }

  void _cycleTheme() {
    final next = switch (_themeMode) {
      ThemeMode.system => ThemeMode.light,
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.system,
    };
    setState(() => _themeMode = next);
    widget.storage?.saveThemeMode(next);
  }

  void _toggleBookmark(String id) {
    setState(() {
      if (_bookmarks.contains(id)) {
        _bookmarks.remove(id);
      } else {
        _bookmarks.add(id);
      }
    });
    widget.storage?.saveBookmarks(_bookmarks);
  }

  void _toggleChecklist(String id) {
    setState(() {
      if (_checkedItems.contains(id)) {
        _checkedItems.remove(id);
      } else {
        _checkedItems.add(id);
      }
    });
    widget.storage?.saveCheckedItems(_checkedItems);
  }

  void _resetChecklist() {
    setState(() => _checkedItems.clear());
    widget.storage?.saveCheckedItems(_checkedItems);
  }

  void _openStreetMode(GuideSection mode) {
    setState(() {
      _streetMode = mode;
      _selectedIndex = 3;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      HomeScreen(
        bookmarks: _bookmarks,
        checkedCount: _checkedItems.length,
        themeMode: _themeMode,
        onCycleTheme: _cycleTheme,
        onNavigateToTab: (index) => setState(() => _selectedIndex = index),
        onOpenStreetMode: _openStreetMode,
        onToggleBookmark: _toggleBookmark,
      ),
      GuideListScreen(
        title: 'Rules in India',
        subtitle: 'Public places, ASI monuments, drones, wildlife & restricted sites.',
        items: PhotoraData.rules,
        bookmarks: _bookmarks,
        onToggleBookmark: _toggleBookmark,
        searchHint: 'Search drones, ASI, railway, wildlife...',
      ),
      GuideListScreen(
        title: 'Legal Rights',
        subtitle: 'Know your constitutional, copyright, and on-ground protections.',
        items: PhotoraData.rights,
        bookmarks: _bookmarks,
        onToggleBookmark: _toggleBookmark,
        searchHint: 'Search copyright, seizure, panorama...',
      ),
      StreetPrivacyScreen(
        activeMode: _streetMode,
        onModeChanged: (mode) => setState(() => _streetMode = mode),
        bookmarks: _bookmarks,
        onToggleBookmark: _toggleBookmark,
      ),
      SavedScreen(
        bookmarks: _bookmarks,
        checkedItems: _checkedItems,
        onToggleBookmark: _toggleBookmark,
        onToggleChecklist: _toggleChecklist,
        onResetChecklist: _resetChecklist,
      ),
    ];

    return MaterialApp(
      title: 'Photora',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: pages),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) => setState(() => _selectedIndex = index),
          destinations: [
            const NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            const NavigationDestination(
              icon: Icon(Icons.gavel_outlined),
              selectedIcon: Icon(Icons.gavel),
              label: 'Rules',
            ),
            const NavigationDestination(
              icon: Icon(Icons.verified_user_outlined),
              selectedIcon: Icon(Icons.verified_user),
              label: 'Rights',
            ),
            const NavigationDestination(
              icon: Icon(Icons.privacy_tip_outlined),
              selectedIcon: Icon(Icons.privacy_tip),
              label: 'Street',
            ),
            NavigationDestination(
              icon: _bookmarks.isEmpty
                  ? const Icon(Icons.bookmark_border)
                  : Badge.count(
                      count: _bookmarks.length,
                      child: const Icon(Icons.bookmark_border),
                    ),
              selectedIcon: const Icon(Icons.bookmark),
              label: 'Saved',
            ),
          ],
        ),
      ),
    );
  }
}
