import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bankprep/app.dart';

void main() {
  testWidgets('shows app title and five navigation destinations', (tester) async {
    await tester.pumpWidget(const BankPrepApp());

    expect(find.text('BANKPREP'), findsOneWidget);
    expect(find.byType(NavigationDestination), findsNWidgets(5));
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Folders'), findsOneWidget);
    expect(find.text('Timer'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
    expect(find.text('To-Do'), findsOneWidget);
  });

  testWidgets('bottom navigation switches between feature screens', (tester) async {
    await tester.pumpWidget(const BankPrepApp());

    await tester.tap(find.text('Folders'));
    await tester.pumpAndSettle();
    expect(find.text('Subject folders'), findsOneWidget);

    await tester.tap(find.text('Timer'));
    await tester.pumpAndSettle();
    expect(find.text('Study timer'), findsOneWidget);

    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();
    expect(find.text('Study progress'), findsOneWidget);

    await tester.tap(find.text('To-Do'));
    await tester.pumpAndSettle();
    expect(find.text('Study tasks'), findsOneWidget);

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to BANKPREP'), findsOneWidget);
  });

  testWidgets('settings icon opens settings screen', (tester) async {
    await tester.pumpWidget(const BankPrepApp());

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Username settings'), findsOneWidget);
  });
}
