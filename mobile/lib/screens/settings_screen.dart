import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../widgets/app_icon.dart';

/// Settings: the profile block first (name, account, currency, tax number),
/// then the app's own settings (sorting, notifications, theme, language).
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _autoSort = true;
  bool _notify = true;
  bool _biometricLock = false;
  int _shopFolderAt = 2; // create a shop folder from this receipt on (2..5)
  String _language = 'Русский';

  static const _languages = ['Русский', 'English', 'Latviešu'];

  /// Placeholder for features that are designed but not wired up yet.
  void _soon(String what) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$what пока не подключён')),
    );
  }

  /// Asks before logging out so a stray tap does not sign the user out.
  Future<void> _confirmLogout() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Выйти из аккаунта?'),
        content: const Text('Чеки останутся в облаке, войти можно снова.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Отмена'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Выйти',
                style: TextStyle(color: Color(0xFFD64545))),
          ),
        ],
      ),
    );
    if (ok == true && mounted) {
      // Sign-out is not wired to a backend yet.
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Выход пока не подключён')),
      );
    }
  }

  /// Language list. Only the choice is stored for now: the screens are not translated yet.
  Future<void> _pickLanguage() async {
    final picked = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.bg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Язык приложения',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              for (final lang in _languages)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(lang,
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.w600)),
                  trailing: lang == _language
                      ? const AppIcon(AppIcons.check,
                          size: 20, color: AppColors.green)
                      : null,
                  onTap: () => Navigator.of(sheetContext).pop(lang),
                ),
            ],
          ),
        ),
      ),
    );
    if (picked != null && mounted) setState(() => _language = picked);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
        children: [
          const Text('Настройки',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),

          // Profile
          const _ProfileCard(),
          const SizedBox(height: 22),
          const _SectionTitle('Профиль'),
          const _Group(children: [
            _NavRow(title: 'Личные данные', value: 'Аня'),
            _NavRow(title: 'Email', value: 'anna@example.com'),
            _NavRow(title: 'Основная валюта', value: 'EUR'),
            _NavRow(title: 'Налоговый номер', value: 'Не указан'),
            _NavRow(title: 'Бухгалтерия', value: 'Не подключена'),
          ]),
          const SizedBox(height: 22),

          // App settings
          const _SectionTitle('Приложение'),
          _Group(children: [
            _SwitchRow(
              title: 'Автосортировка по группам',
              subtitle:
                  'Чеки сами попадают в папки по правилам, без подтверждения',
              value: _autoSort,
              onChanged: (v) => setState(() => _autoSort = v),
            ),
            _StepperRow(
              title: 'Папка магазина со чека',
              subtitle:
                  'Создаётся, когда из одного магазина приходит столько чеков',
              value: _shopFolderAt,
              min: 2,
              max: 5,
              onChanged: (v) => setState(() => _shopFolderAt = v),
            ),
            _SwitchRow(
              title: 'Уведомлять о сортировке',
              value: _notify,
              onChanged: (v) => setState(() => _notify = v),
            ),
            _NavRow(
              title: 'Уведомления',
              value: 'Какие и когда',
              onTap: () => _soon('Уведомления'),
            ),
            const _NavRow(title: 'Правила сортировки', value: '2 правила'),
            const _NavRow(title: 'Тема', value: 'Светлая'),
            _NavRow(title: 'Язык', value: _language, onTap: _pickLanguage),
          ]),
          const SizedBox(height: 22),

          // Connectors with a web version
          const _SectionTitle('Коннекторы'),
          _Group(children: [
            _NavRow(
              title: 'Google Диск',
              value: 'Не подключён',
              onTap: () => _soon('Google Диск'),
            ),
            _NavRow(
              title: 'Добавить коннектор',
              value: '+',
              onTap: () => _soon('Коннекторы'),
            ),
          ]),
          const SizedBox(height: 22),

          // Devices where the account is signed in
          const _SectionTitle('Устройства'),
          _Group(children: [
            const _NavRow(title: 'Этот телефон', value: 'Вы здесь'),
            _NavRow(
              title: 'Ноутбук',
              value: 'Выйти',
              onTap: () => _soon('Выход с устройства'),
            ),
            _NavRow(
              title: 'Браузер на планшете',
              value: 'Выйти',
              onTap: () => _soon('Выход с устройства'),
            ),
          ]),
          const SizedBox(height: 22),

          // Data: export, backup, access lock (last)
          const _SectionTitle('Данные'),
          _Group(children: [
            _NavRow(
              title: 'Экспорт за месяц',
              value: 'Таблица или PDF',
              onTap: () => _soon('Экспорт'),
            ),
            _NavRow(
              title: 'Резервная копия',
              value: 'Не настроена',
              onTap: () => _soon('Резервная копия'),
            ),
            _SwitchRow(
              title: 'Защита входа',
              subtitle: 'Отпечаток или лицо при открытии приложения',
              value: _biometricLock,
              onChanged: (v) => setState(() => _biometricLock = v),
            ),
          ]),
          const SizedBox(height: 24),
          Center(
            child: TextButton(
              onPressed: _confirmLogout,
              child: const Text('Выйти из аккаунта',
                  style: TextStyle(
                      color: Color(0xFFD64545), fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: darkCardDecoration(radius: 26),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.mint,
              shape: BoxShape.circle,
            ),
            child: const Text('АК',
                style: TextStyle(
                    color: AppColors.ink,
                    fontSize: 16,
                    fontWeight: FontWeight.w700)),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Аня',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700)),
                SizedBox(height: 3),
                Text('Рига, Латвия · Бесплатный план',
                    style: TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          Semantics(
            label: 'Изменить профиль',
            button: true,
            child: InkWell(
              onTap: () {},
              customBorder: const CircleBorder(),
              child: Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const AppIcon(AppIcons.pencil,
                    size: 16, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(text,
          style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.muted)),
    );
  }
}

/// White rounded group with hairline dividers between its rows.
class _Group extends StatelessWidget {
  const _Group({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      rows.add(children[i]);
      if (i < children.length - 1) {
        rows.add(const Divider(height: 1, color: AppColors.line));
      }
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: cardDecoration(radius: 22),
      child: Column(children: rows),
    );
  }
}

class _NavRow extends StatelessWidget {
  const _NavRow({required this.title, required this.value, this.onTap});

  final String title;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            Expanded(
              child: Text(title,
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w600)),
            ),
            Flexible(
              child: Text(value,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                  style: const TextStyle(
                      fontSize: 12, color: AppColors.muted)),
            ),
            const SizedBox(width: 6),
            const AppIcon(AppIcons.forward,
                size: 16, color: AppColors.muted),
          ],
        ),
      ),
    );
  }
}

class _SwitchRow extends StatelessWidget {
  const _SwitchRow({
    required this.title,
    this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      activeColor: AppColors.mint,
      title: Text(title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
      subtitle: subtitle == null
          ? null
          : Text(subtitle!,
              style: const TextStyle(fontSize: 11, color: AppColors.muted)),
      value: value,
      onChanged: onChanged,
    );
  }
}

class _StepperRow extends StatelessWidget {
  const _StepperRow({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final int value;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle,
          style: const TextStyle(fontSize: 11, color: AppColors.muted)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: 'Меньше',
            onPressed: value > min ? () => onChanged(value - 1) : null,
            icon: const AppIcon('M5 12h14', size: 22, color: AppColors.ink),
          ),
          Text('$value-й',
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
          IconButton(
            tooltip: 'Больше',
            onPressed: value < max ? () => onChanged(value + 1) : null,
            icon: const AppIcon(AppIcons.plus, size: 22, color: AppColors.ink),
          ),
        ],
      ),
    );
  }
}
