import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:faunanusa_3007/pages/jelajah_page.dart';
import 'package:faunanusa_3007/providers/fauna_provider.dart';
import 'package:faunanusa_3007/services/fauna_service.dart';

import 'fakes/fake_fauna_service.dart';

/// Memasang JelajahPage dengan FaunaProvider yang memakai service palsu.
Future<void> pasangHalaman(WidgetTester tester, FakeFaunaService service) {
  return tester.pumpWidget(
    ChangeNotifierProvider(
      create: (_) => FaunaProvider(service: service),
      child: const MaterialApp(home: JelajahPage()),
    ),
  );
}

void main() {
  testWidgets('keadaan data: grid menampilkan nama fauna', (tester) async {
    await pasangHalaman(
      tester,
      FakeFaunaService(data: [contohFauna(1), contohFauna(2)]),
    );
    await tester.pumpAndSettle();

    expect(find.text('Fauna 1'), findsOneWidget);
    expect(find.text('Fauna 2'), findsOneWidget);
    expect(find.byType(GridView), findsOneWidget);
  });

  testWidgets('keadaan error: pesan dan tombol Coba Lagi tampil', (
    tester,
  ) async {
    final service = FakeFaunaService(
      error: FaunaException('Tidak ada koneksi internet.'),
    );
    await pasangHalaman(tester, service);
    await tester.pumpAndSettle();

    expect(find.text('Gagal memuat data'), findsOneWidget);
    expect(find.text('Tidak ada koneksi internet.'), findsOneWidget);

    // Tombol Coba Lagi memanggil service sekali lagi.
    await tester.tap(find.text('Coba Lagi'));
    await tester.pumpAndSettle();
    expect(service.jumlahPanggilan, 2);
  });

  testWidgets('keadaan kosong: pesan Belum ada satwa tampil', (tester) async {
    await pasangHalaman(tester, FakeFaunaService());
    await tester.pumpAndSettle();

    expect(find.text('Belum ada satwa'), findsOneWidget);
  });
}
