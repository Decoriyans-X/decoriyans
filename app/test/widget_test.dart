import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:decoriyans/main.dart';
import 'package:decoriyans/pages/amazon_finds_page.dart';
import 'package:decoriyans/pages/home_page.dart';

void main() {
  testWidgets('Decoriyans app boots', (WidgetTester tester) async {
    await tester.pumpWidget(const DecoriyansApp());
    await tester.pump();
    expect(find.byType(DecoriyansApp), findsOneWidget);
  });

  testWidgets('Amazon finds page shows its disclosure and product links', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: AmazonFindsPage()));
    await tester.pumpAndSettle();

    expect(find.text('The Edit'), findsOneWidget);
    expect(find.text('View on Amazon').first, findsOneWidget);

    final disclosure = find.text(
      'As an Amazon Associate, Decoriyans earns from qualifying purchases.',
    );
    await tester.scrollUntilVisible(
      disclosure,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(disclosure, findsOneWidget);
  });

  testWidgets('Home page shows the selected Amazon finds in order', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: HomePage())),
    );
    await tester.pumpAndSettle();

    expect(
      find.image(const AssetImage('assets/images/amazon-swim-cap.png')),
      findsOneWidget,
    );
    expect(
      find.image(const AssetImage('assets/images/amazon-family-pajamas.png')),
      findsOneWidget,
    );
    expect(
      find.image(const AssetImage('assets/images/amazon-fairy-lights.png')),
      findsOneWidget,
    );

    final swimCapX = tester.getTopLeft(find.text('Double-Layer Swim Cap')).dx;
    final pajamasX = tester
        .getTopLeft(find.text('Holiday Matching Pajamas'))
        .dx;
    final lightsX = tester
        .getTopLeft(find.text('Battery-Powered Fairy Lights'))
        .dx;
    expect(swimCapX, lessThan(pajamasX));
    expect(pajamasX, lessThan(lightsX));
  });
}
