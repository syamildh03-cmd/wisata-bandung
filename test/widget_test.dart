import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';

import 'package:hello_flutter/main.dart';

void main() {
  testWidgets('menampilkan detail wisata Farm House Lembang', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WisataBandungApp());
    await tester.pumpAndSettle();

    expect(find.text('Wisata Bandung'), findsOneWidget);
    expect(find.text('Farm House Lembang'), findsOneWidget);
    expect(find.text('Tentang tempat ini'), findsOneWidget);
    expect(find.text('Galeri'), findsOneWidget);
    expect(find.textContaining('gagal dimuat'), findsNothing);
  });

  testWidgets('detail wisata tidak overflow pada layar sempit', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const WisataBandungApp());
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Farm House Lembang'), findsOneWidget);
  });
}
