# Receipts app (Flutter)

Flutter port of the "Приложение для чеков" design canvas: home, camera with
filters, tracking, folders and tags, folder detail with a month picker, and settings.

## Run it

```bash
flutter create receipts_app        # creates the platform folders
cd receipts_app
# replace pubspec.yaml and lib/ with the ones from this archive
flutter pub get
flutter run
```

Requires Flutter 3.27 or newer (the code uses `Color.withValues`).

## Data layer

All receipt reads and writes go through `ReceiptRepository`
(`lib/data/receipt_repository.dart`). The app-wide instance is `receipts`
at the bottom of that file. Right now it is `MockReceiptRepository`, which
uses `lib/data.dart`.

Backend: Firebase (Firestore). `FirebaseReceiptRepository`
(`lib/data/firebase_receipt_repository.dart`) implements the interface.
Month counts are stored on each folder document (`folders/{name}.counts`) and
updated in the same batch as the receipt write.

Not switched on yet. To activate it:
1. Create the Firebase project and run `flutterfire configure` (creates
   `lib/firebase_options.dart`, Android/iOS config).
2. In `main()`, call `await Firebase.initializeApp(...)`.
3. Change the one line that creates `receipts` to
   `FirebaseReceiptRepository()`.
4. Create the Firestore composite index for `receipts` on
   `folder` (ascending) + `date` (descending); Firestore prints a link to it on
   the first query that needs it.

Not done: invoices (`invoice()` throws until they are modelled in Firestore),
Firebase Auth, Cloud Storage for photos, and security rules.

Not done yet: screens still read `lib/data.dart` directly. Moving them to the
repository is the next step.

## Camera permissions

Android, `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.CAMERA" />
```

iOS, `ios/Runner/Info.plist`:

```xml
<key>NSCameraUsageDescription</key>
<string>Нужна камера, чтобы сканировать чеки.</string>
```

## What is real and what is still a stub

- Real: navigation, the centre camera button, live camera preview with the
  five colour filters, shutter (saves a picture through the camera plugin),
  folder and tag screens, month switching, the settings controls.
- Stub: receipt recognition (OCR), auto-sorting rules, the tag and folder
  creation (+ button does nothing yet), saving receipts. All data comes from
  `lib/data.dart`.

Recognition is the next step: put an OCR engine behind a `ReceiptParser`
interface (on-device, e.g. ML Kit text recognition, or a cloud API), then feed
its merchant, date and total into the rules in `lib/data.dart`'s replacement repository.
