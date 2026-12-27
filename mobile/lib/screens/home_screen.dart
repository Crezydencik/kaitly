import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../data.dart';
import '../widgets/app_icon.dart';
import '../widgets/app_logo.dart';
import 'folder_detail_screen.dart';
import 'invoice_screen.dart';
import 'parse_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onScan,
    required this.onOpenFolders,
    required this.onSaved,
    required this.onTab,
  });

  final VoidCallback onScan;
  final VoidCallback onOpenFolders;
  final VoidCallback onSaved;

  /// Switches the main tab; used by the invoice screen's bottom menu.
  final ValueChanged<int> onTab;

  @override
  Widget build(BuildContext context) {
    final maxDay = dayValues.reduce((a, b) => a > b ? a : b);

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
        children: [
          Row(
            children: [
              const AppLogo(size: 40),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Пятница, 19 декабря',
                        style: TextStyle(color: AppColors.muted, fontSize: 12)),
                    Text('Привет, Аня',
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.4)),
                  ],
                ),
              ),
              CircleAvatar(
                radius: 21,
                backgroundColor: AppColors.ink,
                child: Text('АК',
                    style: TextStyle(
                        color: AppColors.mint, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // Primary action
          GestureDetector(
            onTap: onScan,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: darkCardDecoration(),
              child: Row(
                children: [
                  Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      color: AppColors.mint,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Center(
                      child: AppIcon(AppIcons.scan,
                          size: 28, color: AppColors.ink),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Сканировать чек',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w700)),
                        SizedBox(height: 3),
                        Text('Разберём и разложим по папкам',
                            style:
                                TextStyle(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Weekly spend
          Container(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
            decoration: cardDecoration(),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Потрачено за неделю',
                            style: TextStyle(
                                color: AppColors.muted, fontSize: 12)),
                        Text('€ 286,40',
                            style: TextStyle(
                                fontSize: 26, fontWeight: FontWeight.w700)),
                      ],
                    ),
                    Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.mintSoft,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Text('+12%',
                          style: TextStyle(
                              color: AppColors.green,
                              fontSize: 12,
                              fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 64,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      for (var i = 0; i < dayValues.length; i++) ...[
                        Expanded(
                          child: Container(
                            height: dayValues[i] / maxDay * 64,
                            decoration: BoxDecoration(
                              color: dayValues[i] == maxDay
                                  ? AppColors.mint
                                  : AppColors.mintTint,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                        if (i < dayValues.length - 1) const SizedBox(width: 8),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    for (final d in dayLabels)
                      Expanded(
                        child: Text(d,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                fontSize: 10, color: AppColors.muted)),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Folders
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Папки',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
              GestureDetector(
                onTap: onOpenFolders,
                child: const Text('Все',
                    style: TextStyle(
                        fontSize: 12,
                        color: AppColors.green,
                        fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 118,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: folderItems.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, i) {
                final f = folderItems[i];
                return GestureDetector(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => FolderDetailScreen(folder: f),
                    ),
                  ),
                  child: Container(
                    width: 118,
                    padding: const EdgeInsets.all(14),
                    decoration: cardDecoration(radius: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: AppColors.mintTint,
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Center(
                            child: AppIcon(f.icon,
                                size: 18, color: AppColors.ink)),
                        ),
                        const Spacer(),
                        Text(f.name,
                            style: const TextStyle(
                                fontSize: 13, fontWeight: FontWeight.w600)),
                        Text('${f.counts.last} чеков',
                            style: const TextStyle(
                                fontSize: 11, color: AppColors.muted)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),

          // Recent
          const Text('Недавно',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          for (final r in recentReceipts)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => r.isInvoice
                        ? InvoiceScreen(number: depoInvoice.number, onNavigate: onTab)
                        : ParseScreen(onSaved: onSaved),
                  ),
                ),
                child: _ReceiptTile(receipt: r),
              ),
            ),
        ],
      ),
    );
  }
}

class _ReceiptTile extends StatelessWidget {
  const _ReceiptTile({required this.receipt});

  final Receipt receipt;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: cardDecoration(radius: 18),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.bg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: AppIcon(AppIcons.receipt, size: 18, color: AppColors.ink),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(receipt.shop,
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w600)),
                Text('#${receipt.tag} · ${receipt.meta}',
                    style: const TextStyle(
                        fontSize: 11, color: AppColors.muted)),
              ],
            ),
          ),
          Text(receipt.sum,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
