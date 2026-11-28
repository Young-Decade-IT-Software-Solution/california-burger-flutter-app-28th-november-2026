import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/api_service.dart';

class AppState extends ChangeNotifier {
  final ApiService _api = ApiService();

  // 1. Language & RTL
  Locale _locale = const Locale('en');
  Locale get locale => _locale;
  bool get isArabic => _locale.languageCode == 'ar';

  void setLocale(Locale loc) {
    _locale = loc;
    notifyListeners();
  }

  void toggleLanguage() {
    _locale = _locale.languageCode == 'en' ? const Locale('ar') : const Locale('en');
    notifyListeners();
  }

  // 2. Auth & Customer Profile
  UserModel? currentUser;
  bool get isLoggedIn => currentUser != null;

  Future<bool> loginWithOtp(String phone, String code, {String? name}) async {
    final res = await _api.verifyOtp(phone, code, name: name);
    if (res['success'] == true) {
      final u = res['data']['user'];
      currentUser = UserModel.fromJson(u);
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    currentUser = null;
    notifyListeners();
  }

  // 3. Branches & Google Maps & Reviews
  List<BranchModel> branches = [];
  BranchModel? selectedBranch;

  Future<void> loadBranches() async {
    branches = await _api.fetchBranches();
    if (branches.isNotEmpty && selectedBranch == null) {
      selectedBranch = branches.first;
    }
    notifyListeners();
  }

  void selectBranch(BranchModel branch) {
    selectedBranch = branch;
    notifyListeners();
  }

  // 4. Product Menu
  List<CategoryModel> categories = [];
  List<ProductModel> products = [];
  String selectedCategoryId = '';
  String searchQuery = '';

  Future<void> loadMenu() async {
    final data = await _api.fetchMenu();
    categories = data['categories'] ?? [];
    products = data['products'] ?? [];
    if (categories.isNotEmpty && selectedCategoryId.isEmpty) {
      selectedCategoryId = categories.first.id;
    }
    notifyListeners();
  }

  void selectCategory(String catId) {
    selectedCategoryId = catId;
    notifyListeners();
  }

  void setSearchQuery(String q) {
    searchQuery = q;
    notifyListeners();
  }

  List<ProductModel> get filteredProducts {
    return products.where((p) {
      final matchesCat = selectedCategoryId.isEmpty || p.categoryId == selectedCategoryId;
      final matchesSearch = searchQuery.isEmpty ||
          p.nameEn.toLowerCase().contains(searchQuery.toLowerCase()) ||
          p.nameAr.contains(searchQuery);
      return matchesCat && matchesSearch;
    }).toList();
  }

  // 5. Digital Waitlist
  WaitlistTicketModel? activeWaitlistTicket;

  void joinWaitlist({required int partySize, required String guestName}) {
    final branch = selectedBranch ?? (branches.isNotEmpty ? branches.first : null);
    activeWaitlistTicket = WaitlistTicketModel(
      id: 'ticket_${DateTime.now().millisecondsSinceEpoch}',
      ticketNumber: 'CB-${(100 + (DateTime.now().second % 50))}',
      branchId: branch?.id ?? 'br_olaya',
      branchNameEn: branch?.nameEn ?? 'Al Olaya Branch - Riyadh',
      branchNameAr: branch?.nameAr ?? 'فرع العليا - الرياض',
      partySize: partySize,
      guestName: guestName,
      status: 'waiting',
      queuePosition: 3,
      estimatedWaitMinutes: 20,
    );
    notifyListeners();
  }

  void cancelWaitlist() {
    activeWaitlistTicket = null;
    notifyListeners();
  }

  // 6. Customer Complaints
  List<ComplaintModel> complaints = [];

  void submitComplaint({
    required String branchName,
    required String subject,
    required String description,
  }) {
    final complaint = ComplaintModel(
      id: 'cmp_${DateTime.now().millisecondsSinceEpoch}',
      complaintNumber: 'CMP-${(100000 + (DateTime.now().millisecond * 100))}',
      branchName: branchName,
      subject: subject,
      description: description,
      status: 'open',
      adminResponse: '',
      createdAt: DateTime.now(),
    );
    complaints.insert(0, complaint);
    notifyListeners();
  }

  // 7. Cart & Online Delivery Ordering
  List<CartItemModel> cart = [];
  String appliedVoucherCode = '';
  double voucherDiscount = 0.0;
  int pointsToRedeem = 0;
  Map<String, dynamic>? lastPlacedOrder;

  double get cartSubtotal {
    double sum = 0.0;
    for (var it in cart) {
      sum += it.itemTotal;
    }
    return sum;
  }

  double get cartVatAmount => cartSubtotal * 0.15; // 15% VAT
  double get cartDeliveryFee => cart.isEmpty ? 0.0 : 15.0; // 15 SAR delivery
  double get pointsDiscount => (pointsToRedeem / 20); // 20 pts = 1 SAR

  double get cartTotal {
    if (cart.isEmpty) return 0.0;
    final total = (cartSubtotal - voucherDiscount - pointsDiscount) + cartVatAmount + cartDeliveryFee;
    return total > 0 ? total : 0.0;
  }

  void addToCart(ProductModel product, {int quantity = 1, List<OptionItemModel>? options}) {
    final existingIndex = cart.indexWhere((it) => it.product.id == product.id);
    if (existingIndex >= 0) {
      cart[existingIndex].quantity += quantity;
    } else {
      cart.add(CartItemModel(product: product, quantity: quantity, selectedOptions: options));
    }
    notifyListeners();
  }

  void updateCartQuantity(int index, int qty) {
    if (index >= 0 && index < cart.length) {
      if (qty <= 0) {
        cart.removeAt(index);
      } else {
        cart[index].quantity = qty;
      }
      notifyListeners();
    }
  }

  void clearCart() {
    cart.clear();
    appliedVoucherCode = '';
    voucherDiscount = 0.0;
    pointsToRedeem = 0;
    notifyListeners();
  }

  void applyVoucher(String code) {
    if (code.trim().toUpperCase() == 'CALI15') {
      appliedVoucherCode = 'CALI15';
      voucherDiscount = cartSubtotal * 0.15;
      notifyListeners();
    }
  }

  void checkoutOrder({required String address, required String paymentMethod}) {
    lastPlacedOrder = {
      'orderNumber': 'TCB-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      'branchName': selectedBranch?.nameEn ?? 'Al Olaya Branch',
      'itemsCount': cart.fold<int>(0, (sum, i) => sum + i.quantity),
      'subtotal': cartSubtotal,
      'vatAmount': cartVatAmount,
      'deliveryFee': cartDeliveryFee,
      'total': cartTotal,
      'paymentMethod': paymentMethod,
      'address': address,
      'status': 'confirmed',
      'createdAt': DateTime.now().toIso8601String(),
    };

    // Award loyalty points (1 pt per 1 SAR spent)
    if (currentUser != null) {
      final earnedPts = cartSubtotal.floor();
      currentUser = UserModel(
        id: currentUser!.id,
        name: currentUser!.name,
        phone: currentUser!.phone,
        email: currentUser!.email,
        loyaltyPoints: currentUser!.loyaltyPoints + earnedPts,
        tier: currentUser!.tier,
        preferredLanguage: currentUser!.preferredLanguage,
      );
    }

    clearCart();
    notifyListeners();
  }

  // 8. Loyalty Rewards
  List<RewardModel> rewards = [
    RewardModel(
      id: 'rew_1',
      titleEn: 'Free Animal-Style Loaded Fries',
      titleAr: 'بطاطس أنيمال ستايل مجانية',
      descriptionEn: 'Redeem 250 points for California loaded fries.',
      descriptionAr: 'استبدل ٢٥٠ نقطة ببطاطس أنيمال ستايل المحملة مجاناً.',
      pointsRequired: 250,
      imageUrl: 'https://images.unsplash.com/photo-1576107232684-1279f3908594?auto=format&fit=crop&w=400&q=80',
    ),
    RewardModel(
      id: 'rew_2',
      titleEn: '20 SAR Off Order Voucher',
      titleAr: 'قسيمة خصم ٢٠ ريال سعودي',
      descriptionEn: 'Redeem 400 points for flat 20 SAR off.',
      descriptionAr: 'استبدل ٤٠٠ نقطة بخصم ٢٠ ريال سعودي على طلبك.',
      pointsRequired: 400,
      imageUrl: 'https://images.unsplash.com/photo-1559526324-4b87b5e36e44?auto=format&fit=crop&w=400&q=80',
    ),
    RewardModel(
      id: 'rew_3',
      titleEn: 'Free Hand-Spun Shake',
      titleAr: 'ميلك شيك يدوي مجاني',
      descriptionEn: 'Redeem 300 points for any hand-spun shake.',
      descriptionAr: 'استبدل ٣٠٠ نقطة بأي ميلك شيك يدوي مجاناً.',
      pointsRequired: 300,
      imageUrl: 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?auto=format&fit=crop&w=400&q=80',
    ),
  ];

  bool redeemReward(RewardModel rew) {
    if (currentUser != null && currentUser!.loyaltyPoints >= rew.pointsRequired) {
      currentUser = UserModel(
        id: currentUser!.id,
        name: currentUser!.name,
        phone: currentUser!.phone,
        email: currentUser!.email,
        loyaltyPoints: currentUser!.loyaltyPoints - rew.pointsRequired,
        tier: currentUser!.tier,
        preferredLanguage: currentUser!.preferredLanguage,
      );
      notifyListeners();
      return true;
    }
    return false;
  }

  // 9. Merchandise Store
  List<MerchandiseModel> merchandise = [];

  Future<void> loadMerchandise() async {
    merchandise = await _api.fetchMerchandise();
    notifyListeners();
  }

  // 10. Interactive Waiting Games
  int gameScore = 0;
  int gameHighScore = 0;

  void addGameScore(int points) {
    gameScore += points;
    if (gameScore > gameHighScore) {
      gameHighScore = gameScore;
    }
    notifyListeners();
  }

  void resetGame() {
    gameScore = 0;
    notifyListeners();
  }

  void awardGamePoints(int pts) {
    if (currentUser != null) {
      currentUser = UserModel(
        id: currentUser!.id,
        name: currentUser!.name,
        phone: currentUser!.phone,
        email: currentUser!.email,
        loyaltyPoints: currentUser!.loyaltyPoints + pts,
        tier: currentUser!.tier,
        preferredLanguage: currentUser!.preferredLanguage,
      );
      notifyListeners();
    }
  }

  void init() {
    loadBranches();
    loadMenu();
    loadMerchandise();
    // Pre-populate demo user if not logged in
    currentUser = UserModel(
      id: 'demo_user',
      name: 'Fahad Al-Otaibi',
      phone: '+966 50 123 4567',
      email: 'fahad@example.sa',
      loyaltyPoints: 380,
      tier: 'silver',
      preferredLanguage: 'en',
    );
  }
}
