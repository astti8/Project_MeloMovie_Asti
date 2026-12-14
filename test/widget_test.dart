import 'package:flutter_test/flutter_test.dart';

import 'package:melomovie/main.dart';

void main() {
  testWidgets('Halaman sambutan tampil dengan tombol Masuk dan Daftar',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('MeloMovie'), findsOneWidget);
    expect(find.text('Masuk'), findsOneWidget);
    expect(find.text('Daftar'), findsOneWidget);
  });

  testWidgets('Halaman daftar menampilkan form nama, email, dan sandi',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Daftar'));
    await tester.pumpAndSettle();

    expect(find.text('Nama Lengkap'), findsOneWidget);
    expect(find.text('Kata Sandi'), findsOneWidget);
  });
}
