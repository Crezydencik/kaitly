import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../data.dart';
import '../data/receipt_repository.dart';
import '../widgets/app_icon.dart';
import '../widgets/bottom_nav.dart';

/// Read-only view of one invoice (накладная). The folder and tag can be
/// changed from the "..." menu; nothing else is editable.
class InvoiceScreen extends StatefulWidget {
  const InvoiceScreen({
    super.key,
    required this.number,
    required this.onNavigate,
  });

  final String number;

  /// Opens a main tab. The screen pops itself first.
  final ValueChanged<int> onNavigate;

  @override
  State<InvoiceScreen> createState() => _InvoiceScreenState();
}

const _folderOptions = ['Ремонт', 'Продукты', 'Транспорт', 'Работа'];
const _tagOptions = ['налог', 'командировка', 'подарок', 'без НДС'];

class _InvoiceScreenState extends State<InvoiceScreen> {
  String? _folder;
  String? _tag;

  Future<void> _openMenu(Invoice invoice) async {
    final picked = await showModalBottomSheet<(String, String)>(
      context: context,
      backgroundColor: AppColors.bg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _FolderTagSheet(
        folder: _folder ?? invoice.folder,
        tag: _tag ?? invoice.tag,
      ),
    );
    if (picked != null && mounted) {
      setState(() {
        _folder = picked.$1;
        _tag = picked.$2;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        bottom: false,
        child: FutureBuilder<Invoice>(
          future: receipts.invoice(widget.number),
          builder: (context, snapshot) {
            final invoice = snapshot.data;
            if (invoice == null) {
              return const Center(child: CircularProgressIndicator());
            }
            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 110),
              children: [
                _Header(
                  onBack: () => Navigator.of(context).pop(),
                  onMore: () => _openMenu(invoice),
                ),
                const SizedBox(height: 14),
                _SummaryCard(invoice: invoice),
                const SizedBox(height: 14),
                _ItemsCard(lines: invoice.lines),
                const SizedBox(height: 14),
                _TotalsCard(totals: invoice.totals),
                const SizedBox(height: 14),
                Text(
                  'Папка: ${_folder ?? invoice.folder} · Тег: #${_tag ?? invoice.tag}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 12, color: AppColors.muted),
                ),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: BottomNav(
        index: -1,
        onTap: (i) {
          Navigator.of(context).popUntil((route) => route.isFirst);
          widget.onNavigate(i);
        },
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.onBack, required this.onMore});

  final VoidCallback onBack;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Semantics(
          label: 'Назад',
          button: true,
          child: InkWell(
            borderRadius: BorderRadius.circular(999),
            onTap: onBack,
            child: const SizedBox(
              width: 40,
              height: 40,
              child: Center(
                child: AppIcon(AppIcons.back, size: 22, color: AppColors.ink),
              ),
            ),
          ),
        ),
        const SizedBox(width: 4),
        const Expanded(
          child: Text('Накладная',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.mintSoft,
            borderRadius: BorderRadius.circular(999),
          ),
          child: const Text('Распознано на 96%',
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.green)),
        ),
        const SizedBox(width: 4),
        Semantics(
          label: 'Папка и теги',
          button: true,
          child: InkWell(
            borderRadius: BorderRadius.circular(999),
            onTap: onMore,
            child: const SizedBox(
              width: 40,
              height: 40,
              child: Center(
                child: AppIcon(AppIcons.more, size: 22, color: AppColors.ink),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.invoice});

  final Invoice invoice;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: cardDecoration(radius: 22),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(invoice.shop,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text('${invoice.date} · № ${invoice.number}',
                    style: const TextStyle(
                        fontSize: 11, color: AppColors.muted)),
              ],
            ),
          ),
          Text(invoice.total,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}

class _ItemsCard extends StatelessWidget {
  const _ItemsCard({required this.lines});

  final List<InvoiceLine> lines;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: cardDecoration(radius: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Позиции · ${lines.length}',
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w700)),
              const Text('цены без НДС',
                  style: TextStyle(fontSize: 11, color: AppColors.muted)),
            ],
          ),
          for (final line in lines)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Container(
                padding: const EdgeInsets.only(top: 10),
                decoration: const BoxDecoration(
                  border: Border(top: BorderSide(color: AppColors.mintTint)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(line.name,
                              style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  height: 1.35)),
                          const SizedBox(height: 3),
                          Text(
                              '${line.qty} · ${line.price} · ${line.discount}',
                              style: const TextStyle(
                                  fontSize: 11, color: AppColors.muted)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(line.sum,
                        style: const TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _TotalsCard extends StatelessWidget {
  const _TotalsCard({required this.totals});

  final List<InvoiceTotal> totals;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: cardDecoration(radius: 22),
      child: Column(
        children: [
          for (final t in totals)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(t.label,
                      style: TextStyle(
                          fontSize: 13,
                          color: t.bold ? AppColors.ink : AppColors.muted,
                          fontWeight:
                              t.bold ? FontWeight.w700 : FontWeight.w400)),
                  Text(t.value,
                      style: TextStyle(
                          fontSize: 13,
                          fontWeight:
                              t.bold ? FontWeight.w800 : FontWeight.w600)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Bottom sheet with folder and tag choices for the invoice.
class _FolderTagSheet extends StatefulWidget {
  const _FolderTagSheet({required this.folder, required this.tag});

  final String folder;
  final String tag;

  @override
  State<_FolderTagSheet> createState() => _FolderTagSheetState();
}

class _FolderTagSheetState extends State<_FolderTagSheet> {
  late String _folder = widget.folder;
  late String _tag = widget.tag;

  Widget _chips(List<String> options, String selected, ValueChanged<String> onPick) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final o in options)
          ChoiceChip(
            label: Text(o),
            selected: o == selected,
            onSelected: (_) => onPick(o),
            selectedColor: AppColors.mint,
            backgroundColor: Colors.white,
            side: BorderSide(
                color: o == selected ? AppColors.mint : AppColors.line),
            showCheckmark: false,
            labelStyle: const TextStyle(
                fontWeight: FontWeight.w600, color: AppColors.ink),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Папка',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            _chips(_folderOptions, _folder, (v) => setState(() => _folder = v)),
            const SizedBox(height: 18),
            const Text('Теги',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            _chips(_tagOptions, _tag, (v) => setState(() => _tag = v)),
            const SizedBox(height: 20),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.mint,
                foregroundColor: AppColors.ink,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: () => Navigator.of(context).pop((_folder, _tag)),
              child: const Text('Готово',
                  style: TextStyle(fontWeight: FontWeight.w700)),
            ),
          ],
        ),
      ),
    );
  }
}
