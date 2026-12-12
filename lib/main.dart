import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'pages/jelajah_page.dart';
import 'providers/fauna_provider.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(
    // Provider dipasang di atas MaterialApp supaya bisa dipakai semua halaman.
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FaunaProvider()),
      ],
      child: const FaunaNusaApp(),
    ),
  );
}

class FaunaNusaApp extends StatelessWidget {
  const FaunaNusaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FaunaNusa 3007',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const JelajahPage(),
    );
  }
}
