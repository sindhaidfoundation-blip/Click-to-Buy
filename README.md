# ShopConnect

A Flutter 3 / Dart 3 marketplace app for local shopkeepers and customers, backed by Firebase Authentication, Cloud Firestore, and Firebase Storage.

## Features
- Shared customer and seller registration/login with role-based routing
- Seller product catalogue, image uploads, order management, and profile
- Customer product browsing/search, cart, checkout, and order history
- Real-time Firestore chat between customers and sellers
- Provider-based cart state
- Material 3 interface with a Deep Purple theme

## Requirements
- Flutter 3.x and Dart 3.0+
- Android Studio / Xcode toolchains
- A Firebase project with Authentication (Email/Password), Cloud Firestore, and Storage enabled

## Setup
1. Install Flutter and verify with `flutter doctor`.
2. Clone this repository and run `flutter pub get`.
3. Install FlutterFire CLI: `dart pub global activate flutterfire_cli`.
4. From the project root run `flutterfire configure` and select your Firebase project and Android/iOS apps.
5. Enable Email/Password in Firebase Authentication.
6. Create the Firestore database and deploy `firestore.rules`.
7. Deploy `storage.rules` with Firebase Storage rules.
8. Run `flutter run`.

The generated `firebase_options.dart` is environment-specific and should not be committed with private configuration. Never commit service-account JSON files or private keys.

## Data collections
- `users/{uid}`
- `products/{productId}`
- `orders/{orderId}`
- `chats/{chatId}/messages/{messageId}`

## Production checklist
- Replace permissive development rules with least-privilege rules before launch.
- Validate seller/customer ownership on every write.
- Add payment provider integration only after choosing a supported payment gateway.
- Configure Firebase App Check, backups, monitoring, and billing alerts.
- Test Android and iOS builds on physical devices.

## License
Choose and add a license before distributing this project.
