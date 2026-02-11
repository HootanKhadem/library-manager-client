import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:library_manager/ui/pages/home_page.dart';
import 'package:library_manager/ui/style_constants.dart';

Widget _bootstrap(Widget child) {
  return MaterialApp(
    theme: ThemeData.dark().copyWith(
      scaffoldBackgroundColor: LibraryColors.background,
    ),
    home: Scaffold(body: child),
  );
}

void main() {
  testWidgets('HomePage switches to mobile layout on narrow screens', (tester) async {
    // Set mobile size
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;

    await tester.pumpWidget(_bootstrap(const HomePage()));
    await tester.pumpAndSettle();

    // In mobile layout, the sidebar is moved below or is a Column child.
    // We check if the Divider exists (which we added for mobile layout)
    expect(find.byType(Divider), findsOneWidget);
    
    // Check if grid has 2 columns (implied by layout but hard to check directly without keys)
    // But we can check that no overflow is reported
    expect(tester.takeException(), isNull);

    addTearDown(tester.view.resetPhysicalSize);
  });

  testWidgets('HomePage uses desktop layout on wide screens', (tester) async {
    // Set desktop size
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1.0;

    await tester.pumpWidget(_bootstrap(const HomePage()));
    await tester.pumpAndSettle();

    // In desktop layout, the Divider is NOT present
    expect(find.byType(Divider), findsNothing);
    
    // Check for "Popular books" (sidebar title)
    expect(find.text('Popular books'), findsOneWidget);

    expect(tester.takeException(), isNull);

    addTearDown(tester.view.resetPhysicalSize);
  });
}
