import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../data.dart';
import '../widgets/app_icon.dart';

class TrackingScreen extends StatefulWidget {
  const TrackingScreen({super.key});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  int _month = months.length - 1;
  int? _bar; // selected day index, null = show peak

  @override
  Widget build(BuildContext context) {
    final maxDay = dayValues.reduce((a, b) => a > b ? a : b);
    final peakIndex = dayValues.indexOf(maxDay);
    final sel = _bar;
    final label = sel == null
        ? 'Пик: ${dayLabels[peakIndex]}'
        : '${dayLabels[sel]} · € ${dayValues[sel].toStringAsFixed(0)},00';

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(months[_month],
                        style: const TextStyle(
                            color: AppColors.muted, fontSize: 12)),
                    const Text('Траты',
                        style:
                            TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Предыдущий месяц',
                onPressed: _month > 0
                    ? () => setState(() {
                          _month--;
                          _bar = null;
                        })
                    : null,
                icon: const AppIcon(AppIcons.back, color: AppColors.ink),
              ),
              IconButton(
                tooltip: 'Следующий месяц',
                onPressed: _month < months.length - 1
                    ? () => setState(() {
                          _month++;
                          _bar = null;
                        })
                    : null,
                icon: const AppIcon(AppIcons.forward, color: AppColors.ink),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Total card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: darkCardDecoration(radius: 26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Итого за месяц',
                        style: TextStyle(color: Colors.white70, fontSize: 12)),
                    Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.mint,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Text('Синхр. ✓',
                          style: TextStyle(
                              color: AppColors.ink,
                              fontSize: 12,
                              fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(monthTotals[_month],
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 10),
                Text('${monthCounts[_month]} чеков · 7 папок',
                    style: const TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Day bars: tap a day to see its value
          Container(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
            decoration: cardDecoration(),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('По дням',
                        style:
                            TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                    Text(label,
                        style: const TextStyle(
                            fontSize: 12, color: AppColors.muted)),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 110,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      for (var i = 0; i < dayValues.length; i++)
                        GestureDetector(
                          onTap: () => setState(() => _bar = _bar == i ? null : i),
                          child: SizedBox(
                            width: 28,
                            height: 110,
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: Container(
                                width: 8,
                                height: dayValues[i] / maxDay * 96,
                                decoration: BoxDecoration(
                                  color: (sel ?? peakIndex) == i
                                      ? AppColors.ink
                                      : const Color(0xFFA8EBCF),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    for (var i = 0; i < dayLabels.length; i++)
                      SizedBox(
                        width: 28,
                        child: Text(
                          dayLabels[i],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 10,
                            color: (sel ?? peakIndex) == i
                                ? AppColors.ink
                                : AppColors.muted,
                            fontWeight: (sel ?? peakIndex) == i
                                ? FontWeight.w700
                                : FontWeight.w400,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          const Text('Последние чеки',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          for (final r in recentReceipts)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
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
                          Text(r.meta,
                              style: const TextStyle(
                                  fontSize: 11, color: AppColors.muted)),
                        ],
                      ),
                    ),
                    Text(r.sum,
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
