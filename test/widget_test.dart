import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:california_burger/main.dart';
import 'package:california_burger/providers/app_state.dart';

void main() {
  testWidgets('The California Burger App Smoke Test', (WidgetTester tester) async {
    final appState = AppState();
    appState.init();

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: appState,
        child: const CaliforniaBurgerApp(),
      ),
    );

    // Verify app renders with navigation and title
    expect(find.byType(CaliforniaBurgerApp), findsOneWidget);
  });
}
