import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'pages/login_page.dart';
import 'providers/fauna_provider.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  // Wajib sebelum memanggil kode native (Firebase) sebelum runApp.
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    // Provider dipasang di atas MaterialApp supaya bisa dipakai semua halaman.
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => FaunaProvider())],
      child: const FaunaNusaApp(),
    ),
  );
}

class FaunaNusaApp extends StatelessWidget {
  const FaunaNusaApp({super.key, this.home = const LoginPage()});

  /// Halaman awal; bisa diganti saat testing.
  final Widget home;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FaunaNusa 3007',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: home,
    );
  }
}
