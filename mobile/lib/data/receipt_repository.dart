// All receipt reads and writes go through this interface.
// Screens must not talk to a database directly: when the backend is chosen
// (Firebase now, Postgres later), only the implementation below changes.

import '../data.dart' as demo;
import 'firebase_receipt_repository.dart';

/// A receipt to save, as produced by the scanner or the parse screen.
class ReceiptDraft {
  const ReceiptDraft({
    required this.shop,
    required this.sum,
    required this.folder,
    required this.date,
  });

  final String shop;

  /// Amount in cents, so totals never suffer from float rounding.
  final int sum;

  final String folder;
  final DateTime date;
}

abstract class ReceiptRepository {
  /// Folders with receipt counts per month.
  Future<List<demo.FolderItem>> folders();

  /// Latest receipts for the home screen.
  Future<List<demo.Receipt>> recentReceipts({int limit = 10});

  /// Receipts inside one folder, newest first.
  Future<List<demo.FolderReceipt>> receiptsInFolder(String folder);

  /// Saves a receipt. Month totals and counts are updated by the backend.
  Future<void> saveReceipt(ReceiptDraft draft);

  /// One invoice by its document number.
  Future<demo.Invoice> invoice(String number);
}

/// Demo implementation on top of lib/data.dart. Nothing is persisted.
class MockReceiptRepository implements ReceiptRepository {
  final List<ReceiptDraft> _saved = [];

  @override
  Future<List<demo.FolderItem>> folders() async => demo.folderItems;

  @override
  Future<List<demo.Receipt>> recentReceipts({int limit = 10}) async =>
      demo.recentReceipts.take(limit).toList();

  // Demo data has no folder field yet, so every folder shows the same list.
  @override
  Future<List<demo.FolderReceipt>> receiptsInFolder(String folder) async =>
      demo.folderReceipts;

  @override
  Future<void> saveReceipt(ReceiptDraft draft) async {
    _saved.add(draft);
  }

  @override
  Future<demo.Invoice> invoice(String number) async => demo.depoInvoice;
}

/// The app-wide repository. Swap the implementation here.
final ReceiptRepository receipts = FirebaseReceiptRepository();
