import 'package:flutter/material.dart';
import '../data/reference_data.dart';
import '../models/app_models.dart';
import '../services/storage_service.dart';
import '../theme/app_theme.dart';
import '../widgets/illustrations.dart';
import 'about_screen.dart';
import 'emergency_contacts_screen.dart';

class QuickRefHubScreen extends StatefulWidget {
  const QuickRefHubScreen({super.key});

  @override
  State<QuickRefHubScreen> createState() => _QuickRefHubScreenState();
}

class _QuickRefHubScreenState extends State<QuickRefHubScreen> {
  String _selectedCatId = ReferenceData.checklists.first.id;

  ChecklistCategory get _activeCategory => ReferenceData.checklists.firstWhere(
        (c) => c.id == _selectedCatId,
        orElse: () => ReferenceData.checklists.first,
      );

  Future<void> _showAddItemDialog(
    BuildContext context,
    AppState appState,
    ChecklistCategory category,
  ) async {
    final titleCtrl = TextEditingController();
    final noteCtrl = TextEditingController();
    final formKey = GlobalKey<FormState>();

    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Add to ${category.title}'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: titleCtrl,
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Item name *',
                  hintText: 'e.g., Extra spectacles / baby diapers',
                ),
                validator: (v) {
                  if ((v?.trim() ?? '').isEmpty) {
                    return 'Please enter an item name.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: noteCtrl,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Note (Optional)',
                  hintText: 'e.g., Store in top pocket',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              if (!(formKey.currentState?.validate() ?? false)) return;
              await appState.addCustomChecklistItem(
                categoryId: category.id,
                title: titleCtrl.text,
                note: noteCtrl.text,
              );
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Add Item'),
          ),
        ],
      ),
    );

    titleCtrl.dispose();
    noteCtrl.dispose();
  }

  Future<void> _confirmReset(
    BuildContext context,
    AppState appState,
    ChecklistCategory category,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset Checklist?'),
        content: Text(
          'Uncheck all items inside "${category.title}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.emergency),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await appState.resetCategoryChecklist(category);
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final category = _activeCategory;
    final items = appState.getItemsForCategory(category);
    final checked = appState.getCheckedCountForCategory(category);
    final pct = items.isEmpty ? 0.0 : checked / items.length;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quick Reference & More'),
        actions: [
          IconButton(
            tooltip: 'Emergency Contacts',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const EmergencyContactsScreen(),
              ),
            ),
            icon: const Icon(Icons.call_rounded, color: AppColors.emergency),
          ),
          IconButton(
            tooltip: 'About ShelterSafe',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const AboutScreen(),
              ),
            ),
            icon: const Icon(Icons.info_outline_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: ResponsiveContainer(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Directory & About shortcuts
                Row(
                  children: [
                    Expanded(
                      child: Card(
                        child: InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const EmergencyContactsScreen(),
                            ),
                          ),
                          child: const Padding(
                            padding: EdgeInsets.all(14),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.sos_rounded,
                                  color: AppColors.emergency,
                                  size: 26,
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Helplines',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 13.5,
                                        ),
                                      ),
                                      Text(
                                        '112, NDMA, NDRF',
                                        style: TextStyle(fontSize: 11.5),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Card(
                        child: InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const AboutScreen(),
                            ),
                          ),
                          child: const Padding(
                            padding: EdgeInsets.all(14),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.info_rounded,
                                  color: AppColors.primary,
                                  size: 26,
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'About App',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 13.5,
                                        ),
                                      ),
                                      Text(
                                        'Sources & info',
                                        style: TextStyle(fontSize: 11.5),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // At-a-Glance Golden Rules
                const SectionHeader(title: 'Golden Rules at a Glance'),
                const SizedBox(height: 10),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cols = constraints.maxWidth >= 650 ? 3 : 2;
                    return GridView.builder(
                      itemCount: ReferenceData.goldenRules.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: cols,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 1.38,
                      ),
                      itemBuilder: (context, i) {
                        final rule = ReferenceData.goldenRules[i];
                        final color = rule['color'] as Color;
                        return Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: isDark ? 0.17 : 0.09),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: color.withValues(alpha: 0.28),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(rule['icon'] as IconData,
                                      size: 18, color: color),
                                  const SizedBox(width: 6),
                                  Text(
                                    rule['title'] as String,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800,
                                      color: color,
                                    ),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              Text(
                                rule['rule'] as String,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13,
                                  height: 1.2,
                                ),
                                maxLines: 2,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                rule['detail'] as String,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: isDark
                                      ? AppColors.darkTextSecondary
                                      : AppColors.lightTextSecondary,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: 22),

                // Interactive Emergency Checklists
                const SectionHeader(title: 'Emergency Checklists'),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: ReferenceData.checklists.map((cat) {
                      final selected = cat.id == _selectedCatId;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          avatar: Icon(
                            cat.icon,
                            size: 16,
                            color: selected ? Colors.white : cat.color,
                          ),
                          label: Text(cat.title.split(' ').take(2).join(' ')),
                          selected: selected,
                          selectedColor: cat.color,
                          showCheckmark: false,
                          labelStyle: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 12.5,
                            color: selected ? Colors.white : null,
                          ),
                          onSelected: (_) =>
                              setState(() => _selectedCatId = cat.id),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 12),

                // Active checklist header card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    category.title,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  Text(
                                    category.subtitle,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: isDark
                                          ? AppColors.darkTextSecondary
                                          : AppColors.lightTextSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '$checked/${items.length}',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: category.color,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: pct,
                            minHeight: 8,
                            color: category.color,
                            backgroundColor:
                                category.color.withValues(alpha: 0.14),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            TextButton.icon(
                              onPressed: () =>
                                  _showAddItemDialog(context, appState, category),
                              icon: const Icon(Icons.add_rounded, size: 18),
                              label: const Text('Add Custom Item'),
                            ),
                            const Spacer(),
                            if (checked > 0)
                              TextButton.icon(
                                onPressed: () =>
                                    _confirmReset(context, appState, category),
                                icon: const Icon(Icons.restart_alt_rounded,
                                    size: 18),
                                label: const Text('Reset'),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                ...items.map((item) {
                  final isChecked = appState.isItemChecked(item.id);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Card(
                      child: CheckboxListTile(
                        value: isChecked,
                        activeColor: category.color,
                        controlAffinity: ListTileControlAffinity.leading,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        onChanged: (_) =>
                            appState.toggleChecklistItem(item.id),
                        title: Text(
                          item.title,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            decoration: isChecked
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            color: isChecked
                                ? (isDark
                                    ? AppColors.darkTextSecondary
                                    : AppColors.lightTextSecondary)
                                : null,
                          ),
                        ),
                        subtitle: item.note != null
                            ? Text(
                                item.note!,
                                style: const TextStyle(fontSize: 12),
                              )
                            : null,
                        secondary: item.isCustom
                            ? IconButton(
                                tooltip: 'Delete custom item',
                                icon: const Icon(
                                  Icons.delete_outline_rounded,
                                  color: AppColors.emergency,
                                  size: 20,
                                ),
                                onPressed: () => appState
                                    .removeCustomChecklistItem(item.id),
                              )
                            : null,
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
