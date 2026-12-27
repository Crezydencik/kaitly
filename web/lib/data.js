// Demo data, copied from the Flutter app (lib/data.dart). Replace with a real API later.

export const months = ['Октябрь 2026', 'Ноябрь 2026', 'Декабрь 2026'];
export const monthTotals = ['€ 842,10', '€ 1 031,55', '€ 1 284,60'];
export const monthCounts = [38, 43, 47];

export const folders = [
  { name: 'Продукты', counts: [6, 11, 18] },
  { name: 'Транспорт', counts: [3, 5, 9] },
  { name: 'Здоровье', counts: [2, 3, 6] },
  { name: 'Работа', counts: [4, 8, 14] },
  { name: 'Овощи', counts: [1, 3, 5] },
];

export const receipts = [
  { shop: 'Продукты 24', meta: 'Еда · 19.12, 13:04', sum: '€ 7,45', tag: 'еда', invoice: false },
  { shop: 'Аптека Vita', meta: 'Здоровье · 18.12, 19:40', sum: '€ 23,90', tag: 'здоровье', invoice: false },
  { shop: 'Circle K', meta: 'Транспорт · 17.12, 08:15', sum: '€ 58,00', tag: 'бензин', invoice: false },
  { shop: 'SIA DEPO DIY', meta: 'Ремонт · 30.09, накладная', sum: '€ 177,62', tag: 'налог', invoice: true },
];

export const invoice = {
  supplier: 'SIA DEPO DIY',
  number: 'KRA1317106',
  date: '30.09.2026',
  lines: [
    { name: 'Профиль 2000×500×18 мм', qty: 3, price: '59,48', sum: '59,48' },
    { name: 'Профиль 2400×600×18 мм', qty: 3, price: '84,27', sum: '84,27' },
    { name: 'Тройник DN110/110/67', qty: 1, price: '2,06', sum: '2,06' },
    { name: 'Переход DN110/50', qty: 1, price: '0,98', sum: '0,98' },
  ],
  netTotal: '146,79',
  vat: '30,83',
  total: '177,62',
};

export const settingsGroups = [
  {
    title: 'Приложение',
    rows: [
      { label: 'Автосортировка по группам', value: 'Вкл' },
      { label: 'Уведомления', value: 'Какие и когда' },
      { label: 'Тема', value: 'Светлая' },
      { label: 'Язык', value: 'Русский' },
    ],
  },
  {
    title: 'Коннекторы',
    rows: [{ label: 'Google Диск', value: 'Не подключён' }],
  },
  {
    title: 'Устройства',
    rows: [
      { label: 'Этот компьютер', value: 'Вы здесь' },
      { label: 'Телефон', value: 'Выйти' },
    ],
  },
];
