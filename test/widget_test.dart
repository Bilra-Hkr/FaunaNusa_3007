import 'package:flutter_test/flutter_test.dart';

import 'package:faunanusa_3007/main.dart';

void main() {
  testWidgets('Aplikasi menampilkan nama FaunaNusa', (tester) async {
    await tester.pumpWidget(const FaunaNusaApp());
    expect(find.text('FaunaNusa'), findsOneWidget);
  });
}
