class UserModel {
  final String id;
  final String name;
  final String phone;
  final String email;
  final int loyaltyPoints;
  final String tier;
  final String preferredLanguage;

  UserModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.loyaltyPoints,
    required this.tier,
    required this.preferredLanguage,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      loyaltyPoints: json['loyaltyPoints'] ?? 0,
      tier: json['tier'] ?? 'bronze',
      preferredLanguage: json['preferredLanguage'] ?? 'en',
    );
  }
}

class BranchModel {
  final String id;
  final String nameEn;
  final String nameAr;
  final String city;
  final String addressEn;
  final String addressAr;
  final double latitude;
  final double longitude;
  final String phone;
  final String operatingHoursEn;
  final String operatingHoursAr;
  final String googleMapsUrl;
  final String googleReviewUrl;
  final double averageRating;
  final int reviewCount;
  final bool isWaitlistEnabled;

  BranchModel({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.city,
    required this.addressEn,
    required this.addressAr,
    required this.latitude,
    required this.longitude,
    required this.phone,
    required this.operatingHoursEn,
    required this.operatingHoursAr,
    required this.googleMapsUrl,
    required this.googleReviewUrl,
    required this.averageRating,
    required this.reviewCount,
    required this.isWaitlistEnabled,
  });

  factory BranchModel.fromJson(Map<String, dynamic> json) {
    final coords = json['coordinates'] ?? {};
    return BranchModel(
      id: json['_id'] ?? '',
      nameEn: json['nameEn'] ?? '',
      nameAr: json['nameAr'] ?? '',
      city: json['city'] ?? '',
      addressEn: json['addressEn'] ?? '',
      addressAr: json['addressAr'] ?? '',
      latitude: (coords['latitude'] as num?)?.toDouble() ?? 24.7136,
      longitude: (coords['longitude'] as num?)?.toDouble() ?? 46.6753,
      phone: json['phone'] ?? '',
      operatingHoursEn: json['operatingHoursEn'] ?? '',
      operatingHoursAr: json['operatingHoursAr'] ?? '',
      googleMapsUrl: json['googleMapsUrl'] ?? '',
      googleReviewUrl: json['googleReviewUrl'] ?? '',
      averageRating: (json['averageRating'] as num?)?.toDouble() ?? 4.8,
      reviewCount: json['reviewCount'] ?? 1000,
      isWaitlistEnabled: json['isWaitlistEnabled'] ?? true,
    );
  }
}

class CategoryModel {
  final String id;
  final String nameEn;
  final String nameAr;
  final String imageUrl;

  CategoryModel({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.imageUrl,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['_id'] ?? '',
      nameEn: json['nameEn'] ?? '',
      nameAr: json['nameAr'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
    );
  }
}

class OptionItemModel {
  final String id;
  final String nameEn;
  final String nameAr;
  final double priceExtra;

  OptionItemModel({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.priceExtra,
  });

  factory OptionItemModel.fromJson(Map<String, dynamic> json) {
    return OptionItemModel(
      id: json['_id'] ?? '',
      nameEn: json['nameEn'] ?? '',
      nameAr: json['nameAr'] ?? '',
      priceExtra: (json['priceExtra'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

class ProductModel {
  final String id;
  final String nameEn;
  final String nameAr;
  final String descriptionEn;
  final String descriptionAr;
  final double price;
  final int calories;
  final String categoryId;
  final String imageUrl;
  final bool isBestSeller;
  final List<OptionItemModel> options;

  ProductModel({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.descriptionEn,
    required this.descriptionAr,
    required this.price,
    required this.calories,
    required this.categoryId,
    required this.imageUrl,
    required this.isBestSeller,
    required this.options,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final catId = json['category'] is Map ? json['category']['_id'] : json['category'] ?? '';
    return ProductModel(
      id: json['_id'] ?? '',
      nameEn: json['nameEn'] ?? '',
      nameAr: json['nameAr'] ?? '',
      descriptionEn: json['descriptionEn'] ?? '',
      descriptionAr: json['descriptionAr'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      calories: json['calories'] ?? 0,
      categoryId: catId.toString(),
      imageUrl: json['imageUrl'] ?? '',
      isBestSeller: json['isBestSeller'] ?? false,
      options: [],
    );
  }
}

class CartItemModel {
  final ProductModel product;
  int quantity;
  List<OptionItemModel> selectedOptions;

  CartItemModel({
    required this.product,
    this.quantity = 1,
    List<OptionItemModel>? selectedOptions,
  }) : selectedOptions = selectedOptions ?? [];

  double get itemTotal {
    double extras = 0.0;
    for (var opt in selectedOptions) {
      extras += opt.priceExtra;
    }
    return (product.price + extras) * quantity;
  }
}

class WaitlistTicketModel {
  final String id;
  final String ticketNumber;
  final String branchId;
  final String branchNameEn;
  final String branchNameAr;
  final int partySize;
  final String guestName;
  final String status;
  final int queuePosition;
  final int estimatedWaitMinutes;

  WaitlistTicketModel({
    required this.id,
    required this.ticketNumber,
    required this.branchId,
    required this.branchNameEn,
    required this.branchNameAr,
    required this.partySize,
    required this.guestName,
    required this.status,
    required this.queuePosition,
    required this.estimatedWaitMinutes,
  });

  factory WaitlistTicketModel.fromJson(Map<String, dynamic> json) {
    final branch = json['branch'] is Map ? json['branch'] : {};
    return WaitlistTicketModel(
      id: json['_id'] ?? '',
      ticketNumber: json['ticketNumber'] ?? '',
      branchId: branch['_id'] ?? '',
      branchNameEn: branch['nameEn'] ?? 'California Burger',
      branchNameAr: branch['nameAr'] ?? 'ذا كاليفورنيا برجر',
      partySize: json['partySize'] ?? 2,
      guestName: json['guestName'] ?? 'Guest',
      status: json['status'] ?? 'waiting',
      queuePosition: json['queuePosition'] ?? 1,
      estimatedWaitMinutes: json['estimatedWaitMinutes'] ?? 15,
    );
  }
}

class ComplaintModel {
  final String id;
  final String complaintNumber;
  final String branchName;
  final String subject;
  final String description;
  final String status;
  final String adminResponse;
  final DateTime createdAt;

  ComplaintModel({
    required this.id,
    required this.complaintNumber,
    required this.branchName,
    required this.subject,
    required this.description,
    required this.status,
    required this.adminResponse,
    required this.createdAt,
  });

  factory ComplaintModel.fromJson(Map<String, dynamic> json) {
    final branch = json['branch'] is Map ? json['branch'] : {};
    return ComplaintModel(
      id: json['_id'] ?? '',
      complaintNumber: json['complaintNumber'] ?? '',
      branchName: branch['nameEn'] ?? 'Branch',
      subject: json['subject'] ?? '',
      description: json['description'] ?? '',
      status: json['status'] ?? 'open',
      adminResponse: json['adminResponse'] ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
    );
  }
}

class RewardModel {
  final String id;
  final String titleEn;
  final String titleAr;
  final String descriptionEn;
  final String descriptionAr;
  final int pointsRequired;
  final String imageUrl;

  RewardModel({
    required this.id,
    required this.titleEn,
    required this.titleAr,
    required this.descriptionEn,
    required this.descriptionAr,
    required this.pointsRequired,
    required this.imageUrl,
  });

  factory RewardModel.fromJson(Map<String, dynamic> json) {
    return RewardModel(
      id: json['_id'] ?? '',
      titleEn: json['titleEn'] ?? '',
      titleAr: json['titleAr'] ?? '',
      descriptionEn: json['descriptionEn'] ?? '',
      descriptionAr: json['descriptionAr'] ?? '',
      pointsRequired: json['pointsRequired'] ?? 100,
      imageUrl: json['imageUrl'] ?? '',
    );
  }
}

class MerchandiseModel {
  final String id;
  final String nameEn;
  final String nameAr;
  final String descriptionEn;
  final String descriptionAr;
  final double price;
  final String imageUrl;
  final List<String> sizes;

  MerchandiseModel({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.descriptionEn,
    required this.descriptionAr,
    required this.price,
    required this.imageUrl,
    required this.sizes,
  });

  factory MerchandiseModel.fromJson(Map<String, dynamic> json) {
    List<String> sizeList = ['S', 'M', 'L', 'XL'];
    if (json['variations'] is List) {
      sizeList = (json['variations'] as List)
          .map((v) => v['size']?.toString() ?? 'Standard')
          .toSet()
          .toList();
    }
    return MerchandiseModel(
      id: json['_id'] ?? '',
      nameEn: json['nameEn'] ?? '',
      nameAr: json['nameAr'] ?? '',
      descriptionEn: json['descriptionEn'] ?? '',
      descriptionAr: json['descriptionAr'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      imageUrl: json['imageUrl'] ?? '',
      sizes: sizeList,
    );
  }
}
