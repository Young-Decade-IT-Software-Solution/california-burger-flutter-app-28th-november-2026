import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        AppLocalizations(const Locale('en'));
  }

  bool get isArabic => locale.languageCode == 'ar';

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_name': 'The California Burger',
      'tagline': 'Authentic Smashed Burgers & Shakes',
      'nav_menu': 'Menu',
      'nav_waitlist': 'Waitlist',
      'nav_orders': 'Delivery',
      'nav_loyalty': 'Rewards',
      'nav_more': 'More',
      'cart': 'Cart',
      'checkout': 'Checkout',
      'subtotal': 'Subtotal',
      'delivery_fee': 'Delivery Fee',
      'vat_15': 'VAT (15%)',
      'total': 'Total',
      'sar': 'SAR',
      'add_to_cart': 'Add to Cart',
      'customize': 'Customize',
      'branches': 'Our Branches',
      'operating_hours': 'Operating Hours',
      'get_directions': 'Directions',
      'google_reviews': 'Google Reviews',
      'leave_review': 'Leave a Review',
      'join_waitlist': 'Join Waitlist',
      'party_size': 'Party Size',
      'guests_ahead': 'Guests ahead of you',
      'est_wait_time': 'Est. Wait Time',
      'ticket_number': 'Ticket Number',
      'table_ready_msg': 'Your table will be ready soon!',
      'cancel_waitlist': 'Cancel Waitlist',
      'complaints_inquiries': 'Customer Care & Complaints',
      'submit_complaint': 'Submit Feedback / Concern',
      'select_branch': 'Select Branch',
      'complaint_subject': 'Subject',
      'complaint_details': 'Detailed Concern',
      'complaint_submitted': 'Your feedback has been sent directly to management.',
      'merchandise_store': 'Official Merchandise',
      'interactive_games': 'Play While Waiting',
      'burger_stack_title': 'Burger Stack Challenge',
      'burger_catch_title': 'Catch The Burger',
      'game_instructions': 'Stack and catch fresh burger ingredients to win real loyalty points!',
      'loyalty_points': 'Loyalty Points',
      'available_rewards': 'Available Rewards',
      'points_history': 'Points History',
      'redeem_points': 'Redeem',
      'language': 'Language / اللغة',
      'switch_to_arabic': 'العربية (Arabic)',
      'switch_to_english': 'English',
      'saudi_phone_label': 'Saudi Mobile Number',
      'login_title': 'Welcome to California Burger',
      'enter_otp': 'Enter 6-digit OTP code',
      'verify_and_continue': 'Verify & Continue',
      'order_status': 'Order Status',
      'order_confirmed': 'Confirmed',
      'order_preparing': 'Preparing on the grill',
      'order_out_for_delivery': 'Out for Delivery',
      'order_delivered': 'Delivered',
      'zatca_invoice': 'ZATCA Simplified Tax Invoice',
      'zatca_scan_qr': 'Scan QR Code for Official Saudi Tax Receipt',
      'play_now': 'Play Now & Win Points',
      'score': 'Score',
    },
    'ar': {
      'app_name': 'ذا كاليفورنيا برجر',
      'tagline': 'أشهى سماش برجر وميلك شيك على أصولها',
      'nav_menu': 'قائمة الطعام',
      'nav_waitlist': 'قائمة الانتظار',
      'nav_orders': 'التوصيل',
      'nav_loyalty': 'المكافآت',
      'nav_more': 'المزيد',
      'cart': 'سلة الطلبات',
      'checkout': 'إتمام الطلب',
      'subtotal': 'المجموع الفرعي',
      'delivery_fee': 'رسوم التوصيل',
      'vat_15': 'ضريبة القيمة المضافة (١٥٪)',
      'total': 'المجموع الكلي',
      'sar': 'ر.س',
      'add_to_cart': 'إضافة إلى السلة',
      'customize': 'تخصيص الوجبة',
      'branches': 'فروعنا في المملكة',
      'operating_hours': 'أوقات العمل',
      'get_directions': 'الاتجاهات (خرائط Google)',
      'google_reviews': 'تقييمات Google',
      'leave_review': 'أضف تقييمك على Google',
      'join_waitlist': 'الانضمام لقائمة الانتظار',
      'party_size': 'عدد الضيوف',
      'guests_ahead': 'عدد الضيوف قبلك',
      'est_wait_time': 'الوقت المتوقع للانتظار',
      'ticket_number': 'رقم التذكرة',
      'table_ready_msg': 'طاولتك أوشكت على أن تكون جاهزة!',
      'cancel_waitlist': 'إلغاء الانتظار',
      'complaints_inquiries': 'خدمة العملاء والشكاوى',
      'submit_complaint': 'إرسال ملاحظة أو شكوى',
      'select_branch': 'اختر الفرع',
      'complaint_subject': 'الموضوع',
      'complaint_details': 'تفاصيل الشكوى أو الملاحظة',
      'complaint_submitted': 'تم استلام ملاحظتك وإحالتها للإدارة مباشرة.',
      'merchandise_store': 'المتجر الرسمي والملابس',
      'interactive_games': 'ألعاب أثناء الانتظار',
      'burger_stack_title': 'تحدي رص البرجر',
      'burger_catch_title': 'التقط مكونات البرجر',
      'game_instructions': 'اجمع مكونات البرجر الطازجة واربح نقاط ولاء وقسائم فورية!',
      'loyalty_points': 'نقاط الولاء',
      'available_rewards': 'المكافآت المتاحة',
      'points_history': 'سجل حركة النقاط',
      'redeem_points': 'استبدال',
      'language': 'Language / اللغة',
      'switch_to_arabic': 'العربية (Arabic)',
      'switch_to_english': 'English',
      'saudi_phone_label': 'رقم الجوال السعودي',
      'login_title': 'أهلاً بك في ذا كاليفورنيا برجر',
      'enter_otp': 'أدخل رمز التحقق (٦ أرقام)',
      'verify_and_continue': 'تحقق ومتابعة',
      'order_status': 'حالة الطلب',
      'order_confirmed': 'تم تأكيد الطلب',
      'order_preparing': 'يتم تحضيره على الصاج',
      'order_out_for_delivery': 'جاري التوصيل',
      'order_delivered': 'تم التسليم بنجاح',
      'zatca_invoice': 'فاتورة ضريبية مبسطة (هيئة الزكاة والضريبة والجمارك)',
      'zatca_scan_qr': 'امسح رمز الاستجابة السريعة لعرض الفاتورة المعتمدة',
      'play_now': 'العب الآن واكسب نقاط',
      'score': 'النتيجة',
    }
  };

  String translate(String key) {
    final lang = locale.languageCode;
    return _localizedValues[lang]?[key] ?? _localizedValues['en']?[key] ?? key;
  }
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ar'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}
