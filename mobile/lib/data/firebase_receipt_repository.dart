// Firestore implementation of ReceiptRepository.
//
// Data layout:
//   receipts/{id}          shop, sumCents, folder, date (Timestamp)
//   folders/{name}         icon (String), counts (Map: 'yyyy-MM' -> int)
//
// Month counts live on the folder document and are bumped with
// FieldValue.increment inside the same batch as the receipt write, so a
// receipt and its count can never disagree. Firestore has no SUM query,
// which is why totals are not computed on read.

import 'package:cloud_firestore/cloud_firestore.dart';

import '../data.dart' as demo;
import 'receipt_repository.dart';

/// Months shown by the folder screens. Must match [demo.months] order.
const _monthKeys = ['2026-10', '2026-11', '2026-12'];

const _receipts = 'receipts';
const _folders = 'folders';

class FirebaseReceiptRepository implements ReceiptRepository {
  FirebaseReceiptRepository({FirebaseFirestore? firestore})
      : _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> get _receiptsRef =>
      _db.collection(_receipts);

  CollectionReference<Map<String, dynamic>> get _foldersRef =>
      _db.collection(_folders);

  @override
  Future<List<demo.FolderItem>> folders() async {
    final snap = await _foldersRef.orderBy(FieldPath.documentId).get();
    return [
      for (final doc in snap.docs)
        demo.FolderItem(
          doc.id,
          (doc.data()['icon'] as String?) ?? demo.folderItems.first.icon,
          _countsFrom(doc.data()),
        ),
    ];
  }

  @override
  Future<List<demo.Receipt>> recentReceipts({int limit = 10}) async {
    final snap = await _receiptsRef
        .orderBy('date', descending: true)
        .limit(limit)
        .get();
    return [
      for (final doc in snap.docs)
        () {
          final d = doc.data();
          final date = _dateOf(d);
          return demo.Receipt(
            d['shop'] as String? ?? '',
            '${d['folder'] ?? ''} · ${_shortDate(date)}',
            _formatEuro(d['sumCents'] as int? ?? 0),
            d['tag'] as String? ?? '',
          );
        }(),
    ];
  }

  @override
  Future<List<demo.FolderReceipt>> receiptsInFolder(String folder) async {
    final snap = await _receiptsRef
        .where('folder', isEqualTo: folder)
        .orderBy('date', descending: true)
        .get();
    final weekAgo = DateTime.now().subtract(const Duration(days: 7));
    return [
      for (final doc in snap.docs)
        () {
          final d = doc.data();
          final date = _dateOf(d);
          return demo.FolderReceipt(
            d['shop'] as String? ?? '',
            _shortDateTime(date),
            d['tag'] as String? ?? '',
            _formatEuro(d['sumCents'] as int? ?? 0),
            thisWeek: date.isAfter(weekAgo),
          );
        }(),
    ];
  }

  @override
  Future<void> saveReceipt(ReceiptDraft draft) async {
    final batch = _db.batch();
    batch.set(_receiptsRef.doc(), {
      'shop': draft.shop,
      'sumCents': draft.sum,
      'folder': draft.folder,
      'date': Timestamp.fromDate(draft.date),
    });
    // Nested map with increment: merge-set creates the folder if missing and
    // adds 1 to the month counter without reading the document first.
    batch.set(
      _foldersRef.doc(draft.folder),
      {
        'counts': {_monthKey(draft.date): FieldValue.increment(1)},
      },
      SetOptions(merge: true),
    );
    await batch.commit();
  }

  @override
  Future<demo.Invoice> invoice(String number) {
    // Invoices are not modelled in Firestore yet.
    throw UnimplementedError('Invoice storage is not implemented yet.');
  }

  // ---- helpers ----

  static List<int> _countsFrom(Map<String, dynamic> data) {
    final counts = data['counts'] as Map<String, dynamic>? ?? const {};
    return [for (final k in _monthKeys) (counts[k] as int?) ?? 0];
  }

  static DateTime _dateOf(Map<String, dynamic> d) =>
      (d['date'] as Timestamp?)?.toDate() ?? DateTime.fromMillisecondsSinceEpoch(0);

  static String _monthKey(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}';

  static String _two(int v) => v.toString().padLeft(2, '0');

  static String _shortDate(DateTime d) => '${_two(d.day)}.${_two(d.month)}';

  static String _shortDateTime(DateTime d) =>
      '${_two(d.day)}.${_two(d.month)} · ${_two(d.hour)}:${_two(d.minute)}';

  /// 745 -> '€ 7,45'; 103155 -> '€ 1 031,55' (matches the design's format).
  static String _formatEuro(int cents) {
    final euros = (cents ~/ 100).toString();
    final grouped = StringBuffer();
    for (var i = 0; i < euros.length; i++) {
      if (i > 0 && (euros.length - i) % 3 == 0) grouped.write(' ');
      grouped.write(euros[i]);
    }
    return '€ $grouped,${_two(cents % 100)}';
  }
}
