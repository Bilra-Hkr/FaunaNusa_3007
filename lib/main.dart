import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'widgets/app_logo.dart';

void main() {
  runApp(const FaunaNusaApp());
}

class FaunaNusaApp extends StatelessWidget {
  const FaunaNusaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FaunaNusa 3007',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const _SementaraPage(),
    );
  }
}

/// Halaman sementara untuk mengecek tema, font, dan logo.
/// Nanti diganti halaman Login/Jelajah di commit berikutnya.
class _SementaraPage extends StatelessWidget {
  const _SementaraPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            AppLogo(size: 120),
            SizedBox(height: 20),
            Text(
              'FaunaNusa',
              style: TextStyle(
                color: Colors.white,
                fontSize: 34,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Ensiklopedia fauna khas Indonesia\ndari Sabang sampai Merauke',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFFCFE0D4), fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}
