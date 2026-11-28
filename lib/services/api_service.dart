import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/app_config.dart';
import '../models/models.dart';

class ApiService {
  String? authToken;

  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        if (authToken != null) 'Authorization': 'Bearer $authToken',
      };

  Future<Map<String, dynamic>> requestOtp(String phone) async {
    try {
      final res = await http
          .post(
            Uri.parse('${AppConfig.baseUrl}/auth/otp/request'),
            headers: _headers,
            body: jsonEncode({'phone': phone}),
          )
          .timeout(const Duration(seconds: 4));
      return jsonDecode(res.body);
    } catch (_) {
      // Fallback simulated success
      return {
        'success': true,
        'data': {'devOtp': '123456', 'phone': phone}
      };
    }
  }

  Future<Map<String, dynamic>> verifyOtp(String phone, String code, {String? name}) async {
    try {
      final res = await http
          .post(
            Uri.parse('${AppConfig.baseUrl}/auth/otp/verify'),
            headers: _headers,
            body: jsonEncode({'phone': phone, 'code': code, 'name': name}),
          )
          .timeout(const Duration(seconds: 4));
      final data = jsonDecode(res.body);
      if (data['success'] == true && data['data']?['token'] != null) {
        authToken = data['data']['token'];
      }
      return data;
    } catch (_) {
      authToken = 'mock_jwt_token_saudi_california_burger';
      return {
        'success': true,
        'data': {
          'token': authToken,
          'user': {
            'id': 'user_demo_1',
            'name': name ?? 'Fahad Al-Otaibi',
            'phone': phone,
            'loyaltyPoints': 450,
            'tier': 'silver',
            'preferredLanguage': 'en'
          }
        }
      };
    }
  }

  Future<List<BranchModel>> fetchBranches() async {
    try {
      final res = await http
          .get(Uri.parse('${AppConfig.baseUrl}/branches'), headers: _headers)
          .timeout(const Duration(seconds: 4));
      final json = jsonDecode(res.body);
      final list = json['data']['branches'] as List;
      return list.map((b) => BranchModel.fromJson(b)).toList();
    } catch (_) {
      return _defaultBranches();
    }
  }

  Future<Map<String, dynamic>> fetchMenu() async {
    try {
      final res = await http
          .get(Uri.parse('${AppConfig.baseUrl}/menu'), headers: _headers)
          .timeout(const Duration(seconds: 4));
      final json = jsonDecode(res.body);
      final cats = (json['data']['categories'] as List)
          .map((c) => CategoryModel.fromJson(c))
          .toList();
      final prods = (json['data']['products'] as List)
          .map((p) => ProductModel.fromJson(p))
          .toList();
      return {'categories': cats, 'products': prods};
    } catch (_) {
      return {'categories': _defaultCategories(), 'products': _defaultProducts()};
    }
  }

  Future<List<MerchandiseModel>> fetchMerchandise() async {
    try {
      final res = await http
          .get(Uri.parse('${AppConfig.baseUrl}/merchandise'), headers: _headers)
          .timeout(const Duration(seconds: 4));
      final json = jsonDecode(res.body);
      final list = json['data']['items'] as List;
      return list.map((m) => MerchandiseModel.fromJson(m)).toList();
    } catch (_) {
      return _defaultMerchandise();
    }
  }

  // Built-in authentic California Burger Saudi mock data fallbacks
  List<BranchModel> _defaultBranches() => [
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
          id: 'br_hittin',
          nameEn: 'Hittin Boulevard - Riyadh',
          nameAr: 'فرع حطين بوليفارد - الرياض',
          city: 'Riyadh',
          addressEn: 'Prince Turki Al Awwal Rd, Hittin, Riyadh',
          addressAr: 'طريق الأمير تركي الأول، حطين، الرياض',
          latitude: 24.773822,
          longitude: 46.602319,
          phone: '+966 11 419 8833',
          operatingHoursEn: '01:00 PM - 03:00 AM',
          operatingHoursAr: '٠١:٠٠ ظهراً - ٠٣:٠٠ صباحاً',
          googleMapsUrl: 'https://maps.google.com/?q=24.773822,46.602319',
          googleReviewUrl: 'https://g.page/r/california-burger-hittin/review',
          averageRating: 4.9,
          reviewCount: 3820,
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

  List<CategoryModel> _defaultCategories() => [
        CategoryModel(
          id: 'cat_smash',
          nameEn: 'Smashed Burgers',
          nameAr: 'سماش برجر',
          imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=400&q=80',
        ),
        CategoryModel(
          id: 'cat_chicken',
          nameEn: 'Chicken Specials',
          nameAr: 'سبيشال الدجاج',
          imageUrl: 'https://images.unsplash.com/photo-1625813506062-0aeb1d7a094b?auto=format&fit=crop&w=400&q=80',
        ),
        CategoryModel(
          id: 'cat_fries',
          nameEn: 'Loaded Fries & Sides',
          nameAr: 'بطاطس محملة ومقبلات',
          imageUrl: 'https://images.unsplash.com/photo-1576107232684-1279f3908594?auto=format&fit=crop&w=400&q=80',
        ),
        CategoryModel(
          id: 'cat_shakes',
          nameEn: 'Hand-Spun Shakes',
          nameAr: 'ميلك شيك يدوي',
          imageUrl: 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?auto=format&fit=crop&w=400&q=80',
        ),
      ];

  List<ProductModel> _defaultProducts() => [
        ProductModel(
          id: 'prod_classic',
          nameEn: 'The Cali Classic Double Smashed',
          nameAr: 'ذا كالي كلاسيك دبل سماش',
          descriptionEn: 'Double Angus patties, melted American cheese, grilled onions, California house sauce on toasted brioche.',
          descriptionAr: 'شريحتان أنجوس طازج، جبنة أمريكية ذائبة، بصل مشوي، صوص كاليفورنيا وخبز بريوش محمص.',
          price: 38.0,
          calories: 780,
          categoryId: 'cat_smash',
          imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=600&q=80',
          isBestSeller: true,
          options: [],
        ),
        ProductModel(
          id: 'prod_truffle',
          nameEn: 'Cali Triple Truffle Smashed',
          nameAr: 'كالي تريبل ترفل سماش',
          descriptionEn: 'Three smashed Angus patties, sautéed mushrooms, Swiss cheese, crispy onions, black truffle aioli.',
          descriptionAr: 'ثلاث شرائح أنجوس مع فطر سوتيه، جبنة سويسرية، بصل مقرمش وصوص مايونيز الكمأة السوداء الفاخرة.',
          price: 49.0,
          calories: 950,
          categoryId: 'cat_smash',
          imageUrl: 'https://images.unsplash.com/photo-1586190848861-99aa4a171e90?auto=format&fit=crop&w=600&q=80',
          isBestSeller: true,
          options: [],
        ),
        ProductModel(
          id: 'prod_chicken',
          nameEn: 'West Coast Crispy Chicken',
          nameAr: 'وست كوست كريسبي تشيكن',
          descriptionEn: 'Golden buttermilk crispy chicken, California slaw, sweet pickles, spicy mayo, brioche bun.',
          descriptionAr: 'صدر دجاج مقلي ومقرمش، سلطة كولسلو، مخلل، مايونيز حار داخل خبز البريوش.',
          price: 36.0,
          calories: 710,
          categoryId: 'cat_chicken',
          imageUrl: 'https://images.unsplash.com/photo-1625813506062-0aeb1d7a094b?auto=format&fit=crop&w=600&q=80',
          isBestSeller: false,
          options: [],
        ),
        ProductModel(
          id: 'prod_animal_fries',
          nameEn: 'California Animal-Style Loaded Fries',
          nameAr: 'بطاطس كاليفورنيا أنيمال ستايل',
          descriptionEn: 'Skin-on golden fries, grilled onions, chopped beef bacon, melted double cheddar, California sauce.',
          descriptionAr: 'بطاطس ذهبية، بصل مكرمل، قطع بيكون بقري، جبنة شيدر مضاعفة ذائبة وصوص كاليفورنيا الخاص.',
          price: 26.0,
          calories: 620,
          categoryId: 'cat_fries',
          imageUrl: 'https://images.unsplash.com/photo-1576107232684-1279f3908594?auto=format&fit=crop&w=600&q=80',
          isBestSeller: true,
          options: [],
        ),
        ProductModel(
          id: 'prod_shake',
          nameEn: 'Hand-Spun Strawberry Shortcake Shake',
          nameAr: 'ميلك شيك الفراولة والكعك القصير',
          descriptionEn: 'Rich vanilla bean ice cream, crushed strawberries, graham crumble, whipped cream.',
          descriptionAr: 'آيس كريم فانيليا غني، فراولة طازجة مهروسة، بسكويت غراهام وكريمة مخفوقة.',
          price: 24.0,
          calories: 540,
          categoryId: 'cat_shakes',
          imageUrl: 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?auto=format&fit=crop&w=600&q=80',
          isBestSeller: true,
          options: [],
        ),
      ];

  List<MerchandiseModel> _defaultMerchandise() => [
        MerchandiseModel(
          id: 'merch_hoodie',
          nameEn: 'California Burger Vintage Heavyweight Hoodie',
          nameAr: 'هودي كاليفورنيا برجر كلاسيكي ثقيل',
          descriptionEn: '100% French Terry cotton, 450 GSM vintage black hoodie with embroidered heritage logo.',
          descriptionAr: 'قطن فرنسي ١٠٠٪ فاخر وثقيل ٤٥٠ غرام مع تطريز راقي للشعار.',
          price: 189.0,
          imageUrl: 'https://images.unsplash.com/photo-1556905055-8f358a7a47b2?auto=format&fit=crop&w=600&q=80',
          sizes: ['S', 'M', 'L', 'XL'],
        ),
        MerchandiseModel(
          id: 'merch_cap',
          nameEn: 'Cali Embroidered Corduroy Snapback Cap',
          nameAr: 'قبعة كوردروي مطرزة كاليفورنيا كاب',
          descriptionEn: 'California Crimson red corduroy 6-panel cap with brass buckle.',
          descriptionAr: 'قبعة كوردروي باللون الأحمر الكاليفورني مع مشبك نحاسي أنيق.',
          price: 99.0,
          imageUrl: 'https://images.unsplash.com/photo-1588850561407-ed78c282e89b?auto=format&fit=crop&w=600&q=80',
          sizes: ['Standard'],
        ),
      ];
}
