import 'package:flutter/material.dart';

import '../app_theme.dart';
import 'app_icon.dart';

/// Floating pill nav with icons only. The camera sits in the centre.
class BottomNav extends StatelessWidget {
  const BottomNav({super.key, required this.index, required this.onTap});

  final int index;
  final ValueChanged<int> onTap;

  static const _icons = <String>[
    AppIcons.home,
    AppIcons.folder,
    AppIcons.camera,
    AppIcons.stats,
    AppIcons.settings,
  ];

  static const _labels = <String>['Главная', 'Папки', 'Камера', 'Траты', 'Настройки'];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.94),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: AppColors.line),
          boxShadow: [
            BoxShadow(
              color: AppColors.ink.withValues(alpha: 0.1),
              blurRadius: 28,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(_icons.length, (i) {
            if (i == 2) {
              return Semantics(
                label: _labels[i],
                button: true,
                child: GestureDetector(
                  onTap: () => onTap(i),
                  child: Container(
                    width: 62,
                    height: 62,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.ink,
                      border: Border.all(color: AppColors.bg, width: 4),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.ink.withValues(alpha: 0.3),
                          blurRadius: 24,
                          offset: const Offset(0, 12),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: AppIcon(AppIcons.camera,
                          size: 28, color: Colors.white),
                    ),
                  ),
                ),
              );
            }

            final active = index == i;
            return Semantics(
              label: _labels[i],
              button: true,
              selected: active,
              child: GestureDetector(
                onTap: () => onTap(i),
                child: Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: active ? AppColors.mintSoft : Colors.transparent,
                  ),
                  child: Center(
                    child: AppIcon(
                      _icons[i],
                      size: 22,
                      color: active ? AppColors.green : AppColors.muted,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
