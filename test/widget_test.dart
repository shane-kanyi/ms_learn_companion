import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ms_learn_companion/app/app.dart';
import 'package:ms_learn_companion/core/constants/app_strings.dart';

void main() {
  testWidgets('App shell renders the placeholder home screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: MsLearnCompanionApp()));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.appName), findsWidgets);
    expect(
      find.textContaining('Phase 0 project setup complete'),
      findsOneWidget,
    );
  });
}
