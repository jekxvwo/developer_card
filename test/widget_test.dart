import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:developer_card/main.dart';

void main() {
  testWidgets('Developer profile displays correctly', (tester) async {
    await tester.pumpWidget(const DeveloperCardApp());

    expect(find.text('Віктор Патіюк'), findsOneWidget);

    expect(find.text('Інженерія програмного забезпечення'), findsOneWidget);

    expect(find.byType(CircleAvatar), findsOneWidget);
    expect(find.byType(ListTile), findsNWidgets(4));
    expect(find.text('Група АІК44'), findsOneWidget);
    expect(find.text('Змінити тему'), findsOneWidget);
  });

  testWidgets('Theme switching works correctly', (tester) async {
    await tester.pumpWidget(const DeveloperCardApp());

    final themeButton = find.text('Змінити тему');

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.light,
    );

    await tester.ensureVisible(themeButton);
    await tester.pumpAndSettle();

    await tester.tap(themeButton);
    await tester.pumpAndSettle();

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );

    await tester.ensureVisible(themeButton);
    await tester.pumpAndSettle();

    await tester.tap(themeButton);
    await tester.pumpAndSettle();

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.light,
    );
  });
}
