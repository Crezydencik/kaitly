// Sample data. Replace with the real repository (local DB / API) later.

const months = ['Октябрь 2026', 'Ноябрь 2026', 'Декабрь 2026'];
const monthTotals = ['€ 842,10', '€ 1 031,55', '€ 1 284,60'];
const monthCounts = [38, 43, 47];

class FolderItem {
  const FolderItem(this.name, this.icon, this.counts);

  final String name;

  /// Design icon path, see AppIcons in widgets/app_icon.dart.
  final String icon;

  /// Receipts per month, aligned with [months].
  final List<int> counts;
}

// Icon paths are inlined here to keep data free of widget imports.
const _cart =
    'M3 4h2l2.4 10.2a1 1 0 0 0 1 .8h8.8a1 1 0 0 0 1-.8L20 8H6 M9 20a1 1 0 1 0 0-2 1 1 0 0 0 0 2z M17 20a1 1 0 1 0 0-2 1 1 0 0 0 0 2z';
const _car =
    'M5 16v-5l2-5h10l2 5v5 M3 16h18 M5 16v2 M19 16v2 M7.5 13.5h.01 M16.5 13.5h.01';
const _pulse =
    'M12 20s-7-4.4-7-10a4 4 0 0 1 7-2.6A4 4 0 0 1 19 10c0 5.6-7 10-7 10z';
const _case = 'M4 8h16v11H4z M9 8V5h6v3 M4 13h16';
const _leaf = 'M5 20c0-7 4-12 12-14 0 8-4 13-12 14z M5 20l7-7';

const folderItems = <FolderItem>[
  FolderItem('Продукты', _cart, [6, 11, 18]),
  FolderItem('Транспорт', _car, [3, 5, 9]),
  FolderItem('Здоровье', _pulse, [2, 3, 6]),
  FolderItem('Работа', _case, [4, 8, 14]),
  FolderItem('Овощи', _leaf, [1, 3, 5]),
];

class Receipt {
  const Receipt(this.shop, this.meta, this.sum, this.tag, {this.isInvoice = false});

  final String shop;
  final String meta;
  final String sum;
  final String tag;

  /// Invoices (накладные) open the read-only invoice view, not the scanner.
  final bool isInvoice;
}

const recentReceipts = <Receipt>[
  Receipt('Продукты 24', 'Еда · 19.12, 13:04', '€ 7,45', 'еда'),
  Receipt('Аптека Vita', 'Здоровье · 18.12, 19:40', '€ 23,90', 'здоровье'),
  Receipt('Circle K', 'Транспорт · 17.12, 08:15', '€ 58,00', 'бензин'),
  Receipt('SIA DEPO DIY', 'Ремонт · 30.09, накладная', '€ 177,62', 'налог',
      isInvoice: true),
];

class InvoiceLine {
  const InvoiceLine(this.name, this.qty, this.price, this.discount, this.sum);

  final String name;
  final String qty;

  /// Price without VAT, before the line discount.
  final String price;
  final String discount;
  final String sum;
}

class InvoiceTotal {
  const InvoiceTotal(this.label, this.value, {this.bold = false});

  final String label;
  final String value;
  final bool bold;
}

class Invoice {
  const Invoice({
    required this.shop,
    required this.date,
    required this.number,
    required this.total,
    required this.folder,
    required this.tag,
    required this.lines,
    required this.totals,
  });

  final String shop;
  final String date;
  final String number;
  final String total;
  final String folder;
  final String tag;
  final List<InvoiceLine> lines;
  final List<InvoiceTotal> totals;
}

/// Sample invoice from a DIY store. Bank account and buyer address are left out.
const depoInvoice = Invoice(
  shop: 'SIA DEPO DIY',
  date: '30.09.2026',
  number: 'KRA1317106',
  total: '€ 177,62',
  folder: 'Ремонт',
  tag: 'налог',
  lines: [
    InvoiceLine('Клеёная доска, ель, 2000×500×18 мм', '3 шт', '22,06 €',
        'скидка 10,1%', '59,48 €'),
    InvoiceLine('Клеёная доска, ель, 2400×600×18 мм', '3 шт', '31,23 €',
        'скидка 10,1%', '84,27 €'),
    InvoiceLine('Тройник канализационный DN110/110/67°', '1 шт', '2,34 €',
        'скидка 12,0%', '2,06 €'),
    InvoiceLine('Переход канализационный DN110/50', '1 шт', '1,12 €',
        'скидка 11,9%', '0,98 €'),
  ],
  totals: [
    InvoiceTotal('Сумма без скидки', '€ 163,32'),
    InvoiceTotal('Скидка', '− € 16,53'),
    InvoiceTotal('Без НДС', '€ 146,79'),
    InvoiceTotal('НДС 21%', '€ 30,83'),
    InvoiceTotal('Итого', '€ 177,62', bold: true),
  ],
);

const dayValues = <double>[28, 46, 34, 58, 40, 22, 30];
const dayLabels = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];

const tagNames = ['налог', 'командировка', 'подарок', 'без НДС'];

class FolderReceipt {
  const FolderReceipt(this.shop, this.time, this.tag, this.sum,
      {this.thisWeek = false});

  final String shop;
  final String time;
  final String tag;
  final String sum;
  final bool thisWeek;
}

const folderReceipts = <FolderReceipt>[
  FolderReceipt('Продукты 24', '19.12 · 13:04', 'еда', '€ 7,45', thisWeek: true),
  FolderReceipt('Rimi Brīvības', '18.12 · 18:22', 'налог', '€ 41,80',
      thisWeek: true),
  FolderReceipt('Maxima Centrs', '16.12 · 10:10', 'без НДС', '€ 96,35'),
  FolderReceipt('Продукты 24', '14.12 · 09:41', 'еда', '€ 12,90'),
];
