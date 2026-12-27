import 'dart:io';

import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../widgets/app_icon.dart';

/// Recognised receipt: pick a folder and save. Opened after the shutter,
/// after a gallery pick, or from a receipt row on the home screen.
class ParseScreen extends StatefulWidget {
  const ParseScreen({super.key, required this.onSaved, this.imagePath});

  /// Called after saving, once this screen is popped (the app goes to Folders).
  final VoidCallback onSaved;

  /// Path of the photo the receipt came from (gallery pick or camera shot).
  /// When null, the screen shows the demo receipt only.
  final String? imagePath;

  @override
  State<ParseScreen> createState() => _ParseScreenState();
}

class _ParseScreenState extends State<ParseScreen> {
  static const _folders = ['Продукты', 'Транспорт', 'Здоровье', 'Работа'];
  static const _fields = [
    ('Сумма без НДС', '€ 6,16'),
    ('НДС 21%', '€ 1,29'),
    ('Позиций', '3'),
  ];

  String _folder = _folders.first;
  bool _done = false;

  Future<void> _confirm() async {
    if (_done) return;
    setState(() => _done = true);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    Navigator.of(context).pop();
    widget.onSaved();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  TextButton.icon(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const AppIcon(AppIcons.back,
                        size: 18, color: AppColors.green),
                    label: const Text('Назад'),
                  ),
                  const Spacer(),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.mintSoft,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Text('Распознано на 96%',
                        style: TextStyle(
                            color: Color(0xFF14A37F),
                            fontSize: 12,
                            fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text('Распознано',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
              const SizedBox(height: 16),

              if (widget.imagePath != null) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: SizedBox(
                    height: 160,
                    width: double.infinity,
                    child: Image.file(
                      File(widget.imagePath!),
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: AppColors.mintSoft,
                        alignment: Alignment.center,
                        child: const Text('Фото не открылось',
                            style: TextStyle(color: AppColors.muted)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Receipt summary
              Container(
                padding: const EdgeInsets.all(16),
                decoration: cardDecoration(radius: 22),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Продукты 24',
                                style: TextStyle(
                                    fontSize: 15, fontWeight: FontWeight.w700)),
                            Text('19.12.2026 · 13:04',
                                style: TextStyle(
                                    fontSize: 11, color: AppColors.muted)),
                          ],
                        ),
                        Text('€ 7,45',
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w800)),
                      ],
                    ),
                    const Divider(height: 22, color: AppColors.line),
                    for (final (label, value) in _fields)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(label,
                                style: const TextStyle(
                                    fontSize: 13, color: AppColors.muted)),
                            Text(value,
                                style: const TextStyle(
                                    fontSize: 13, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Folder choice
              Container(
                padding: const EdgeInsets.all(16),
                decoration: cardDecoration(radius: 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Добавить в папку',
                            style: TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w700)),
                        Text('по правилу: Продукты',
                            style: TextStyle(
                                fontSize: 11,
                                color: Color(0xFF14A37F),
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final f in _folders)
                          ChoiceChip(
                            label: Text(f),
                            selected: _folder == f,
                            onSelected: _done
                                ? null
                                : (_) => setState(() => _folder = f),
                            selectedColor: AppColors.mint,
                            backgroundColor: Colors.white,
                            side: BorderSide(
                                color: _folder == f
                                    ? AppColors.mint
                                    : AppColors.line),
                            showCheckmark: false,
                            labelStyle: const TextStyle(
                                fontWeight: FontWeight.w600,
                                color: AppColors.ink),
                          ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text('Тег: #еда',
                        style: TextStyle(fontSize: 12, color: AppColors.muted)),
                  ],
                ),
              ),

              const Spacer(),
              SizedBox(
                height: 54,
                child: FilledButton(
                  onPressed: _done ? null : _confirm,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.mint,
                    foregroundColor: AppColors.ink,
                    disabledBackgroundColor: AppColors.mint,
                    disabledForegroundColor: AppColors.ink,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  child: Text(
                    _done
                        ? 'Сохранено в «$_folder» ✓'
                        : 'Добавить в «$_folder»',
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
