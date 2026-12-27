import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../data.dart';
import '../widgets/app_icon.dart';

class FolderDetailScreen extends StatefulWidget {
  const FolderDetailScreen({super.key, required this.folder});

  final FolderItem folder;

  @override
  State<FolderDetailScreen> createState() => _FolderDetailScreenState();
}

class _FolderDetailScreenState extends State<FolderDetailScreen> {
  static const _filters = ['Все', 'Эта неделя', 'С НДС', 'Без НДС'];

  int _month = months.length - 1;
  String _filter = _filters.first;

  bool _matches(FolderReceipt r) {
    switch (_filter) {
      case 'Эта неделя':
        return r.thisWeek;
      case 'С НДС':
        return r.tag == 'налог';
      case 'Без НДС':
        return r.tag == 'без НДС';
      default:
        return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final f = widget.folder;
    final visible = folderReceipts.where(_matches).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(f.name,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: darkCardDecoration(radius: 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: AppColors.mint,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: AppIcon(f.icon, size: 26, color: AppColors.ink),
                        ),
                      ),
                      Text('${f.counts[_month]} чеков',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      _ArrowButton(
                        icon: AppIcons.back,
                        onTap: _month > 0
                            ? () => setState(() => _month--)
                            : null,
                      ),
                      Expanded(
                        child: Text(months[_month],
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 12)),
                      ),
                      _ArrowButton(
                        icon: AppIcons.forward,
                        onTap: _month < months.length - 1
                            ? () => setState(() => _month++)
                            : null,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text('Итого за месяц',
                      style: TextStyle(color: Colors.white70, fontSize: 12)),
                  Text(monthTotals[_month],
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.w700)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _filters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final name = _filters[i];
                  final selected = name == _filter;
                  return ChoiceChip(
                    label: Text(name),
                    selected: selected,
                    onSelected: (_) => setState(() => _filter = name),
                    selectedColor: AppColors.ink,
                    backgroundColor: Colors.white,
                    side: BorderSide(color: AppColors.line),
                    showCheckmark: false,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : AppColors.ink,
                      fontWeight: FontWeight.w600,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            if (visible.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Center(
                  child: Text('Нет чеков по этому фильтру',
                      style: TextStyle(color: AppColors.muted, fontSize: 12)),
                ),
              ),
            for (final r in visible)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: cardDecoration(radius: 18),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(r.shop,
                                style: const TextStyle(
                                    fontSize: 13, fontWeight: FontWeight.w600)),
                            Text('${r.time} · #${r.tag}',
                                style: const TextStyle(
                                    fontSize: 11, color: AppColors.muted)),
                          ],
                        ),
                      ),
                      Text(r.sum,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ArrowButton extends StatelessWidget {
  const _ArrowButton({required this.icon, required this.onTap});

  final String icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9),
      child: Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: onTap == null ? 0.05 : 0.12),
          borderRadius: BorderRadius.circular(9),
        ),
        child: Center(
          child: AppIcon(icon,
              size: 16,
              color: Colors.white.withValues(alpha: onTap == null ? 0.3 : 1)),
        ),
      ),
    );
  }
}
