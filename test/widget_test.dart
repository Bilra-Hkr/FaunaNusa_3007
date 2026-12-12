import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:faunanusa_3007/main.dart';
import 'package:faunanusa_3007/models/fauna.dart';
import 'package:faunanusa_3007/pages/jelajah_page.dart';
import 'package:faunanusa_3007/providers/fauna_provider.dart';
import 'package:faunanusa_3007/providers/settings_provider.dart';
import 'package:faunanusa_3007/services/fauna_service.dart';

/// Service palsu supaya test tidak butuh internet.
class _KosongService extends FaunaService {
  @override
  Future<List<Fauna>> fetchFauna() async => [];
}

void main() {
  testWidgets('Aplikasi membuka halaman Jelajah', (tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => FaunaProvider(service: _KosongService()),
          ),
          ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ],
        child: const FaunaNusaApp(home: JelajahPage()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Jelajah satwa'), findsOneWidget);
    expect(find.byType(FilledButton), findsOneWidget);
  });
}
