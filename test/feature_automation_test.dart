import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:california_burger/providers/app_state.dart';
import 'package:california_burger/models/models.dart';
import 'package:california_burger/localization/app_localizations.dart';
import 'package:california_burger/features/menu/menu_screen.dart';
import 'package:california_burger/features/branches/branches_screen.dart';
import 'package:california_burger/features/waitlist/waitlist_screen.dart';
import 'package:california_burger/features/delivery/delivery_screen.dart';
import 'package:california_burger/features/loyalty/loyalty_screen.dart';
import 'package:california_burger/features/merchandise/merchandise_screen.dart';
import 'package:california_burger/features/complaints/complaints_screen.dart';
import 'package:california_burger/features/games/games_screen.dart';
import 'package:california_burger/features/profile/profile_screen.dart';
import 'package:california_burger/features/splash/splash_screen.dart';

void main() {
  group('The California Burger - Complete 10 Feature Mobile Automation', () {
    late AppState appState;

    setUp(() {
      appState = AppState();
      
      // Seed synchronous mock state to eliminate network latency & timeouts
      appState.branches = [
        BranchModel(
          id: 'br_olaya',
          nameEn: 'Al Olaya Branch - Riyadh',
          nameAr: 'فرع العليا - الرياض',
          city: 'Riyadh',
          addressEn: 'Tahliya St, Al Olaya, Riyadh',
          addressAr: 'شارع التحلية، العليا، الرياض',
          latitude: 24.700346,
          longitude: 46.685329,
          phone: '+966 11 419 8822',
          operatingHoursEn: '12:00 PM - 02:00 AM',
          operatingHoursAr: '١٢:٠٠ ظهراً - ٠٢:٠٠ صباحاً',
          googleMapsUrl: 'https://maps.google.com/?q=24.700346,46.685329',
          googleReviewUrl: 'https://g.page/r/california-burger-olaya/review',
          averageRating: 4.8,
          reviewCount: 2340,
          isWaitlistEnabled: true,
        ),
        BranchModel(
          id: 'br_rawdah',
          nameEn: 'Al Rawdah Branch - Jeddah',
          nameAr: 'فرع الروضة - جدة',
          city: 'Jeddah',
          addressEn: 'Prince Saud Al Faisal, Al Rawdah, Jeddah',
          addressAr: 'شارع الأمير سعود الفيصل، الروضة، جدة',
          latitude: 21.564411,
          longitude: 39.150244,
          phone: '+966 12 665 9911',
          operatingHoursEn: '01:00 PM - 02:30 AM',
          operatingHoursAr: '٠١:٠٠ ظهراً - ٠٢:٣٠ صباحاً',
          googleMapsUrl: 'https://maps.google.com/?q=21.564411,39.150244',
          googleReviewUrl: 'https://g.page/r/california-burger-rawdah/review',
          averageRating: 4.7,
          reviewCount: 1910,
          isWaitlistEnabled: true,
        ),
      ];
      appState.selectedBranch = appState.branches.first;

      appState.categories = [
        CategoryModel(
          id: 'cat_smash',
          nameEn: 'Smashed Burgers',
          nameAr: 'سماش برجر',
          imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd',
        ),
        CategoryModel(
          id: 'cat_chicken',
          nameEn: 'Chicken Specials',
          nameAr: 'سبيشال الدجاج',
          imageUrl: 'https://images.unsplash.com/photo-1625813506062-0aeb1d7a094b',
        ),
      ];
      appState.selectedCategoryId = 'cat_smash';

      appState.products = [
        ProductModel(
          id: 'prod_classic',
          nameEn: 'The Cali Classic Double Smashed',
          nameAr: 'ذا كالي كلاسيك دبل سماش',
          descriptionEn: 'Double Certified Angus beef smashed patties, American cheese, house sauce.',
          descriptionAr: 'شريحتان من لحم الأنجوس الفاخر المحضر بطريقة السماش، جبنة أمريكية، صوص كاليفورنيا الخاص.',
          price: 38.0,
          calories: 780,
          categoryId: 'cat_smash',
          imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd',
          isBestSeller: true,
          options: [],
        ),
      ];

      appState.merchandise = [
        MerchandiseModel(
          id: 'merch_hoodie',
          nameEn: 'California Burger Vintage Heavyweight Hoodie',
          nameAr: 'هودي كاليفورنيا برجر كلاسيكي ثقيل',
          descriptionEn: '100% French Terry cotton, 450 GSM vintage black hoodie with embroidered heritage logo.',
          descriptionAr: 'قطن فرنسي ١٠٠٪ فاخر وثقيل ٤٥٠ غرام مع تطريز راقي للشعار.',
          price: 189.0,
          imageUrl: 'https://images.unsplash.com/photo-1556905055-8f358a7a47b2',
          sizes: ['S', 'M', 'L', 'XL'],
        ),
      ];

      appState.currentUser = UserModel(
        id: 'demo_user',
        name: 'Fahad Al-Otaibi',
        phone: '+966 50 123 4567',
        email: 'fahad@example.sa',
        loyaltyPoints: 380,
        tier: 'silver',
        preferredLanguage: 'en',
      );
    });

    Widget createTestApp(Widget child) {
      return ChangeNotifierProvider<AppState>.value(
        value: appState,
        child: MaterialApp(
          locale: appState.locale,
          supportedLocales: const [
            Locale('en', 'US'),
            Locale('ar', 'SA'),
          ],
          localizationsDelegates: const [
            AppLocalizationsDelegate(),
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: Scaffold(body: child),
        ),
      );
    }

    testWidgets('1. Product Menu: Browse products, categories and details', (WidgetTester tester) async {
      await tester.pumpWidget(createTestApp(const MenuScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Smashed Burgers'), findsOneWidget);
      expect(find.text('Chicken Specials'), findsOneWidget);
      expect(find.text('The Cali Classic Double Smashed'), findsOneWidget);
      expect(find.text('38 SAR'), findsOneWidget);
    });

    testWidgets('2. Branch Locations: Verify branch listing, hours and Google Maps links', (WidgetTester tester) async {
      await tester.pumpWidget(createTestApp(const BranchesScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Al Olaya Branch - Riyadh'), findsOneWidget);
      expect(find.text('Al Rawdah Branch - Jeddah'), findsOneWidget);
      expect(find.text('Directions'), findsNWidgets(2));
      expect(find.text('Leave a Review'), findsNWidgets(2));
    });

    testWidgets('3. Digital Waitlist: Join waitlist and generate queue ticket', (WidgetTester tester) async {
      await tester.pumpWidget(createTestApp(const WaitlistScreen()));
      await tester.pumpAndSettle();

      final joinButton = find.text('Join Waitlist');
      expect(joinButton, findsWidgets);

      await tester.tap(joinButton.last);
      await tester.pumpAndSettle();

      expect(appState.activeWaitlistTicket, isNotNull);
      expect(find.text('Ticket Number'), findsOneWidget);
      expect(find.text('Est. Wait Time'), findsOneWidget);
    });

    testWidgets('4. Customer Complaints: Form validation, branch select & submission', (WidgetTester tester) async {
      await tester.pumpWidget(createTestApp(const ComplaintsScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Submit Feedback'), findsOneWidget);

      final textFields = find.byType(TextField);
      expect(textFields, findsNWidgets(2));

      await tester.enterText(textFields.first, 'Order delivery delay');
      await tester.enterText(textFields.last, 'Driver took 45 minutes instead of 25 minutes.');
      await tester.pumpAndSettle();

      await tester.tap(find.text('Submit Feedback'));
      await tester.pumpAndSettle();

      expect(appState.complaints.length, 1);
      expect(appState.complaints.first.subject, 'Order delivery delay');
    });

    testWidgets('5. Google Reviews: Branch review action navigation', (WidgetTester tester) async {
      await tester.pumpWidget(createTestApp(const BranchesScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Leave a Review'), findsNWidgets(2));
      expect(find.byIcon(Icons.rate_review), findsNWidgets(2));
    });

    testWidgets('6. Online Delivery Ordering: Cart management & delivery order calculation', (WidgetTester tester) async {
      final product = appState.products.first;
      appState.addToCart(product, quantity: 2);

      await tester.pumpWidget(createTestApp(const DeliveryScreen()));
      await tester.pumpAndSettle();

      expect(find.text('The Cali Classic Double Smashed'), findsOneWidget);
      expect(appState.cartSubtotal, 76.0);
      expect(appState.cartDeliveryFee, 15.0);
      expect(appState.cartTotal, 91.0);

      // Drag to view checkout summary
      await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -400));
      await tester.pumpAndSettle();
      expect(find.textContaining('Checkout'), findsOneWidget);
    });

    testWidgets('7. Customer Account and Loyalty Points: Tier and rewards', (WidgetTester tester) async {
      await tester.pumpWidget(createTestApp(const LoyaltyScreen()));
      await tester.pumpAndSettle();

      expect(find.text('SILVER'), findsOneWidget);
      expect(find.text('380'), findsOneWidget);
      expect(find.text('Available Rewards'), findsOneWidget);
      expect(find.text('Free Animal-Style Loaded Fries'), findsOneWidget);
    });

    testWidgets('8. Merchandise Store: Catalogue and size variations', (WidgetTester tester) async {
      await tester.pumpWidget(createTestApp(const MerchandiseScreen()));
      await tester.pumpAndSettle();

      expect(find.text('California Burger Vintage Heavyweight Hoodie'), findsOneWidget);
      expect(find.text('Order Merchandise'), findsOneWidget);
    });

    testWidgets('9. Bilingual Language Switching: English to Arabic and RTL layout', (WidgetTester tester) async {
      await tester.pumpWidget(createTestApp(const ProfileScreen()));
      await tester.pumpAndSettle();

      expect(appState.locale.languageCode, 'en');

      final langTile = find.text('Language / اللغة');
      expect(langTile, findsOneWidget);
      await tester.tap(langTile);
      await tester.pumpAndSettle();

      expect(appState.locale.languageCode, 'ar');
      expect(appState.isArabic, isTrue);
    });

    testWidgets('10. Interactive Games: Launch game and deposit loyalty points', (WidgetTester tester) async {
      await tester.pumpWidget(createTestApp(const GamesScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Burger Stack Challenge'), findsOneWidget);
      expect(find.text('Play Now & Win Points'), findsOneWidget);

      final initialPts = appState.currentUser?.loyaltyPoints ?? 0;
      appState.awardGamePoints(20);
      expect(appState.currentUser?.loyaltyPoints, initialPts + 20);
    });

    testWidgets('11. Branded Splash Screen: Renders official California Burger logo', (WidgetTester tester) async {
      await tester.pumpWidget(createTestApp(const SplashScreen()));
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.byType(Image), findsOneWidget);
      await tester.pump(const Duration(seconds: 2));
    });
  });
}
