import 'package:material_ui/material_ui.dart';

import '../data/photora_data.dart';
import '../models/guide_item.dart';
import '../widgets/disclaimer_banner.dart';
import '../widgets/guide_card.dart';
import '../widgets/guide_detail_sheet.dart';

class GuideListScreen extends StatefulWidget {
  const GuideListScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.items,
    required this.bookmarks,
    required this.onToggleBookmark,
    this.searchHint = 'Search rules, laws, or places...',
  });

  final String title;
  final String subtitle;
  final List<GuideItem> items;
  final Set<String> bookmarks;
  final ValueChanged<String> onToggleBookmark;
  final String searchHint;

  @override
  State<GuideListScreen> createState() => _GuideListScreenState();
}

class _GuideListScreenState extends State<GuideListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final categories = PhotoraData.categoriesFor(widget.items);
    final query = _searchController.text;

    final filtered = widget.items.where((item) {
      final matchesCategory = _selectedCategory == 'All' || item.category == _selectedCategory;
      return matchesCategory && item.matchesQuery(query);
    }).toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          Text(
            widget.title,
            style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            widget.subtitle,
            style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: widget.searchHint,
              prefixIcon: const Icon(Icons.search),
              suffixIcon: query.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      onPressed: () {
                        _searchController.clear();
                        setState(() {});
                      },
                      icon: const Icon(Icons.close),
                    ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = categories[index];
                return FilterChip(
                  label: Text(category),
                  selected: _selectedCategory == category,
                  onSelected: (_) => setState(() => _selectedCategory = category),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          if (filtered.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 42),
              child: Column(
                children: [
                  Icon(Icons.search_off_outlined, size: 42, color: colors.onSurfaceVariant),
                  const SizedBox(height: 8),
                  Text(
                    'No matching guides found',
                    style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Try clearing your search or choosing "All".',
                    style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                  ),
                ],
              ),
            )
          else
            for (final item in filtered) ...[
              GuideCard(
                item: item,
                isBookmarked: widget.bookmarks.contains(item.id),
                onToggleBookmark: () => widget.onToggleBookmark(item.id),
                onTap: () => showGuideDetailSheet(
                  context,
                  item: item,
                  isBookmarked: widget.bookmarks.contains(item.id),
                  onToggleBookmark: () => widget.onToggleBookmark(item.id),
                ),
              ),
              const SizedBox(height: 12),
            ],
          const SizedBox(height: 4),
          const DisclaimerBanner(),
        ],
      ),
    );
  }
}
