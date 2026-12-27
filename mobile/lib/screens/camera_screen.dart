import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../app_theme.dart';
import '../widgets/app_icon.dart';
import 'parse_screen.dart';

class FilterDef {
  const FilterDef(this.label, this.matrix);

  final String label;

  /// 4x5 colour matrix, row-major, as used by ColorFilter.matrix.
  final List<double> matrix;
}

const _filters = <FilterDef>[
  FilterDef('Оригинал', [
    1, 0, 0, 0, 0, //
    0, 1, 0, 0, 0, //
    0, 0, 1, 0, 0, //
    0, 0, 0, 1, 0,
  ]),
  FilterDef('Ч/Б', [
    0.2126, 0.7152, 0.0722, 0, 0, //
    0.2126, 0.7152, 0.0722, 0, 0, //
    0.2126, 0.7152, 0.0722, 0, 0, //
    0, 0, 0, 1, 0,
  ]),
  FilterDef('Тёплый', [
    1.1, 0, 0, 0, 0, //
    0, 1.0, 0, 0, 0, //
    0, 0, 0.85, 0, 0, //
    0, 0, 0, 1, 0,
  ]),
  FilterDef('Контраст', [
    1.3, 0, 0, 0, -38.25, //
    0, 1.3, 0, 0, -38.25, //
    0, 0, 1.3, 0, -38.25, //
    0, 0, 0, 1, 0,
  ]),
  FilterDef('Скан', [
    0.298, 1.001, 0.101, 0, -51, //
    0.298, 1.001, 0.101, 0, -51, //
    0.298, 1.001, 0.101, 0, -51, //
    0, 0, 0, 1, 0,
  ]),
];

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key, required this.onSaved});

  /// Passed on to the parse screen; called after a receipt is saved.
  final VoidCallback onSaved;

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  CameraController? _controller;
  int _filter = 0;
  int _shots = 0;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) return;
      final controller = CameraController(
        cameras.first,
        ResolutionPreset.high,
        enableAudio: false,
      );
      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() => _controller = controller);
    } catch (_) {
      // No camera or permission denied: the mock receipt preview is shown.
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  /// Takes an existing photo from the gallery and opens it on the parse screen.
  Future<void> _pickFromGallery() async {
    final file = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (file == null || !mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            ParseScreen(onSaved: widget.onSaved, imagePath: file.path),
      ),
    );
  }

  Future<void> _shoot() async {
    if (_busy) return;
    setState(() => _busy = true);
    String? path;
    try {
      final controller = _controller;
      if (controller != null && controller.value.isInitialized) {
        final shot = await controller.takePicture();
        path = shot.path;
      }
      if (mounted) setState(() => _shots++);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    if (!mounted) return;
    if (path == null) {
      await Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => ParseScreen(onSaved: widget.onSaved)),
      );
      return;
    }
    final attach = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => CapturePreviewScreen(imagePath: path!),
      ),
    );
    if (attach == true && mounted) {
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ParseScreen(onSaved: widget.onSaved, imagePath: path),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final filter = _filters[_filter];
    final controller = _controller;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 110),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Камера',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: AppColors.line),
                  ),
                  child: const Text('Авто · HDR',
                      style: TextStyle(fontSize: 12, color: AppColors.green)),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Viewfinder
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ColorFiltered(
                      colorFilter: ColorFilter.matrix(filter.matrix),
                      child: controller != null && controller.value.isInitialized
                          ? CameraPreview(controller)
                          : const _MockReceipt(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Filters
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _filters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final selected = i == _filter;
                  return ChoiceChip(
                    label: Text(_filters[i].label),
                    selected: selected,
                    onSelected: (_) => setState(() => _filter = i),
                    selectedColor: AppColors.mint,
                    backgroundColor: Colors.white,
                    side: BorderSide(
                        color: selected ? AppColors.mint : AppColors.line),
                    labelStyle: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: selected ? AppColors.ink : AppColors.ink,
                    ),
                    showCheckmark: false,
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // Shutter row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 60,
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Semantics(
                          label: 'Добавить из галереи',
                          button: true,
                          child: Material(
                            color: AppColors.mintSoft,
                            shape: const RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(16)),
                              side: BorderSide(color: AppColors.mint, width: 1.5),
                            ),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(16),
                              onTap: _pickFromGallery,
                              child: const SizedBox(
                                width: 52,
                                height: 52,
                                child: Center(
                                  child: AppIcon(AppIcons.gallery,
                                      size: 22, color: AppColors.green),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text('Галерея',
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: AppColors.green)),
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: _shoot,
                  child: AnimatedScale(
                    scale: _busy ? 0.88 : 1,
                    duration: const Duration(milliseconds: 150),
                    child: Container(
                    width: 78,
                    height: 78,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.mint,
                      border: Border.all(color: Colors.white, width: 4),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.mint.withValues(alpha: 0.35),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                  ),
                  ),
                ),
                const SizedBox(width: 60),
              ],
            ),
            const SizedBox(height: 8),
            Text('Снято: $_shots · ${filter.label}',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, color: AppColors.muted)),
          ],
        ),
      ),
    );
  }
}

class _MockReceipt extends StatelessWidget {
  const _MockReceipt();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          colors: [Color(0xFFD9F5EA), Color(0xFFB7EBD6)],
          radius: 1.2,
        ),
      ),
      alignment: Alignment.topCenter,
      padding: const EdgeInsets.only(top: 40),
      child: Container(
        width: 230,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
          boxShadow: [
            BoxShadow(
              color: AppColors.ink.withValues(alpha: 0.18),
              blurRadius: 40,
              offset: const Offset(0, 18),
            ),
          ],
        ),
        child: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('ПРОДУКТЫ 24',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
            Text('ул. Бривибас 12, Рига',
                style: TextStyle(fontSize: 11, color: AppColors.muted)),
            Divider(height: 22),
            _Line('Кофе латте', '3.20'),
            _Line('Круассан', '2.40'),
            _Line('Хлеб ржаной', '1.85'),
            Divider(height: 22),
            _Line('ИТОГО', '7.45', bold: true),
          ],
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line(this.left, this.right, {this.bold = false});

  final String left;
  final String right;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: bold ? 13 : 11,
      fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [Text(left, style: style), Text(right, style: style)],
    );
  }
}

/// Mint corner brackets plus a soft line that sweeps the viewfinder.
/// Shows the photo just taken: retake it, or attach it to a receipt.
class CapturePreviewScreen extends StatelessWidget {
  const CapturePreviewScreen({super.key, required this.imagePath});

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.file(
                    File(imagePath),
                    fit: BoxFit.contain,
                    width: double.infinity,
                    errorBuilder: (_, __, ___) => const Center(
                      child: Text('Фото не открылось',
                          style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(false),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white54),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text('Переснять'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: () => Navigator.of(context).pop(true),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.mint,
                        foregroundColor: AppColors.ink,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text('Приложить',
                          style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
