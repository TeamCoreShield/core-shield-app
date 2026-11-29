// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:core_shield/main.dart';
import 'package:core_shield/theme/app_theme.dart';

void main() {
  testWidgets('dashboard shortcuts render without layout errors', (
    tester,
  ) async {
    await tester.pumpWidget(const CoreShieldApp());
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));

    // Shared typography and palette are applied at the app theme.
    expect(
      app.theme!.textTheme.bodyMedium!.fontFamily,
      AppTypography.bodyFontFamily,
    );
    expect(
      app.theme!.textTheme.headlineSmall!.fontFamily,
      AppTypography.headingFontFamily,
    );
    expect(app.theme!.colorScheme.surface, AppColors.card);
    expect(app.theme!.scaffoldBackgroundColor, AppColors.background);

    await tester.scrollUntilVisible(
      find.text('Explore Core Shield'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Explore Map'), findsOneWidget);
  });
}
