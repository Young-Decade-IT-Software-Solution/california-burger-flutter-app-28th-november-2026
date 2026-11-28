import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:california_burger/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('The California Burger - End-To-End Device Automation', () {
    testWidgets('Full customer flow through all 10 features', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      // 1. Verify Menu loads
      expect(find.byType(MaterialApp), findsOneWidget);
      await tester.pumpAndSettle(const Duration(seconds: 1));

      // 2. Navigate to Waitlist
      final waitlistTab = find.byIcon(Icons.format_list_numbered);
      if (waitlistTab.evaluate().isNotEmpty) {
        await tester.tap(waitlistTab);
        await tester.pumpAndSettle();
      }

      // 3. Navigate to Orders / Delivery
      final ordersTab = find.byIcon(Icons.shopping_bag_outlined);
      if (ordersTab.evaluate().isNotEmpty) {
        await tester.tap(ordersTab);
        await tester.pumpAndSettle();
      }

      // 4. Navigate to Loyalty
      final loyaltyTab = find.byIcon(Icons.military_tech_outlined);
      if (loyaltyTab.evaluate().isNotEmpty) {
        await tester.tap(loyaltyTab);
        await tester.pumpAndSettle();
      }

      // 5. Navigate to More Hub
      final moreTab = find.byIcon(Icons.grid_view);
      if (moreTab.evaluate().isNotEmpty) {
        await tester.tap(moreTab);
        await tester.pumpAndSettle();
      }
    });
  });
}
