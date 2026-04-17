import 'package:flutter_test/flutter_test.dart';

import 'package:ass_1_libary_toast/main.dart';

void main() {
  testWidgets('Halaman awal menampilkan judul kuis dan tombol mulai', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Aplikasi Kuis'), findsOneWidget);
    expect(find.text('Mulai Kuis'), findsOneWidget);
  });
}
