import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../data.dart';
import '../widgets/app_icon.dart';
import 'folder_detail_screen.dart';

/// Each folder has its own colour, so the list reads at a glance.
class _FolderColor {
  const _FolderColor(this.main, this.soft);

  final Color main;
  final Color soft;
}

const _folderColors = <String, _FolderColor>{
  'Продукты': _FolderColor(Color(0xFF3DDC97), Color(0xFFE3F8EF)),
  'Транспорт': _FolderColor(Color(0xFF4C8DFF), Color(0xFFE5EEFF)),
  'Здоровье': _FolderColor(Color(0xFFFF6B8B), Color(0xFFFFE8EE)),
  'Работа': _FolderColor(Color(0xFFFFB547), Color(0xFFFFF2DE)),
  'Овощи': _FolderColor(Color(0xFF8BC34A), Color(0xFFEEF7DE)),
};

class FoldersScreen extends StatefulWidget {
  const FoldersScreen({super.key});

  @override
  State<FoldersScreen> createState() => _FoldersScreenState();
}

class _FoldersScreenState extends State<FoldersScreen> {
  final List<String> _tags = [...tagNames];
  late String _selectedTag = _tags.first;
  bool _auto = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.mint,
        foregroundColor: AppColors.ink,
        elevation: 6,
        tooltip: 'Создать папку или тег',
        onPressed: () => setState(() {
          const name = 'новый';
          if (!_tags.contains(name)) _tags.add(name);
          _selectedTag = name;
        }),
        child: const AppIcon(AppIcons.plus, size: 24, color: AppColors.ink),
      ),
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
          children: [
            const Text('Декабрь 2026',
                style: TextStyle(color: AppColors.muted, fontSize: 12)),
            const Text('Папки и теги',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),

            // Auto-sort rule
            Container(
              padding: const EdgeInsets.all(18),
              decoration: darkCardDecoration(radius: 24),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Авторазбор',
                            style: TextStyle(color: Colors.white70, fontSize: 12)),
                        SizedBox(height: 4),
                        Text('Продукты 24 → Продукты',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w600)),
                        SizedBox(height: 2),
                        Text('Правило срабатывает сразу',
                            style: TextStyle(color: Colors.white54, fontSize: 11)),
                      ],
                    ),
                  ),
                  Switch(
                    value: _auto,
                    activeColor: AppColors.mint,
                    onChanged: (v) => setState(() => _auto = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Folder grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.1,
              children: [
                for (final f in folderItems)
                  _FolderTile(
                    folder: f,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => FolderDetailScreen(folder: f),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 20),

            // Tags
            const Text('Теги',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final t in _tags)
                  ChoiceChip(
                    label: Text('#$t'),
                    selected: _selectedTag == t,
                    onSelected: (_) => setState(() => _selectedTag = t),
                    selectedColor: AppColors.ink,
                    backgroundColor: Colors.white,
                    side: BorderSide(color: AppColors.line),
                    showCheckmark: false,
                    labelStyle: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: _selectedTag == t ? Colors.white : AppColors.ink,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Folder card: coloured gradient, icon, this month's count and three mini bars.
class _FolderTile extends StatelessWidget {
  const _FolderTile({required this.folder, required this.onTap});

  final FolderItem folder;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = _folderColors[folder.name] ?? _folderColors['Продукты']!;
    final maxCount = folder.counts.reduce((a, b) => a > b ? a : b);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [c.soft, Colors.white],
          ),
          border: Border.all(color: AppColors.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: c.main.withValues(alpha: 0.25),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: AppIcon(folder.icon, size: 18, color: c.main),
                  ),
                ),
                const Spacer(),
                Text('${folder.counts.last}',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: c.main)),
              ],
            ),
            const Spacer(),
            Text(folder.name,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            const SizedBox(height: 2),
            const Text('чеков в декабре',
                style: TextStyle(fontSize: 11, color: AppColors.muted)),
            const SizedBox(height: 10),
            // Mini bars: the last three months, the current one highlighted.
            SizedBox(
              height: 26,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (var i = 0; i < folder.counts.length; i++) ...[
                    if (i > 0) const SizedBox(width: 5),
                    Expanded(
                      child: Container(
                        height: 26 * folder.counts[i] / maxCount,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: i == folder.counts.length - 1
                              ? c.main
                              : c.main.withValues(alpha: 0.3),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
