import 'package:material_ui/material_ui.dart';

import '../models/guide_item.dart';
import '../theme/app_theme.dart';

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});

  final RuleStatus status;

  @override
  Widget build(BuildContext context) {
    final (color, icon) = switch (status) {
      RuleStatus.allowed => (AppTheme.statusAllowed, Icons.check_circle_outline),
      RuleStatus.caution => (AppTheme.statusCaution, Icons.warning_amber_rounded),
      RuleStatus.restricted => (AppTheme.statusRestricted, Icons.block_outlined),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            status.label,
            style: TextStyle(
              color: color,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
