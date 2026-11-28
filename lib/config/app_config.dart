class AppConfig {
  static const String appName = 'The California Burger';
  static const String appNameAr = 'ذا كاليفورنيا برجر';
  static const String defaultCurrency = 'SAR';
  static const String defaultCurrencyAr = 'ر.س';
  static const double standardVatRate = 0.15; // 15% VAT in Saudi Arabia
  static const double standardDeliveryFee = 15.0; // SAR

  // Development API URL (supports Android Emulator 10.0.2.2, iOS Simulator localhost, or local machine IP)
  static const String baseUrl = 'http://10.0.2.2:5000/api';
  static const String webBaseUrl = 'http://localhost:5000/api';

  static const String supportPhone = '+966920000123';
  static const String supportEmail = 'care@californiaburger.sa';
}
