import 'package:flutter/material.dart';
import 'screens/auth/login_screen.dart';

class ShopConnectApp extends StatelessWidget {
  const ShopConnectApp({super.key, this.startupError});

  final String? startupError;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ShopConnect',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2457C5)),
        useMaterial3: true,
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: startupError == null
          ? const LoginScreen()
          : FirebaseSetupErrorScreen(error: startupError!),
    );
  }
}

class FirebaseSetupErrorScreen extends StatelessWidget {
  const FirebaseSetupErrorScreen({super.key, required this.error});

  final String error;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('ShopConnect setup')),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.cloud_off, size: 56),
                  const SizedBox(height: 16),
                  Text('Firebase is not configured',
                      style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 12),
                  const Text(
                    'Run “flutterfire configure” from the project folder, '
                    'select your Firebase project and target platforms, then rebuild.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  SelectableText(error),
                ],
              ),
            ),
          ),
        ),
      );
}
