import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state.dart';
import '../../theme/app_colors.dart';
import '../../localization/app_localizations.dart';
import '../../models/models.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);
    final loc = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        title: Column(
          children: [
            Text(
              loc.isArabic ? 'ذا كاليفورنيا برجر' : 'The California Burger',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            if (state.selectedBranch != null)
              Text(
                loc.isArabic ? state.selectedBranch!.nameAr : state.selectedBranch!.nameEn,
                style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.language, color: AppColors.primaryRed),
            tooltip: 'Language / اللغة',
            onPressed: () => state.toggleLanguage(),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search & Filter
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: TextField(
              onChanged: (val) => state.setSearchQuery(val),
              decoration: InputDecoration(
                hintText: loc.isArabic ? 'ابحث في قائمة الطعام...' : 'Search delicious burgers, fries, shakes...',
                prefixIcon: const Icon(Icons.search, color: AppColors.primaryRed),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.borderSubtle),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.borderSubtle),
                ),
              ),
            ),
          ),

          // Categories Horizontal Chips
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: state.categories.length,
              itemBuilder: (context, index) {
                final cat = state.categories[index];
                final isSelected = cat.id == state.selectedCategoryId;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(
                      loc.isArabic ? cat.nameAr : cat.nameEn,
                      style: TextStyle(
                        color: isSelected ? Colors.white : AppColors.charcoal,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                    selected: isSelected,
                    selectedColor: AppColors.primaryRed,
                    backgroundColor: Colors.white,
                    side: BorderSide(
                      color: isSelected ? AppColors.primaryRed : AppColors.borderSubtle,
                    ),
                    onSelected: (_) => state.selectCategory(cat.id),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 8),

          // Product List
          Expanded(
            child: state.filteredProducts.isEmpty
                ? Center(
                    child: Text(
                      loc.isArabic ? 'لا توجد منتجات مطابقة' : 'No menu items found',
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: state.filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product = state.filteredProducts[index];
                      return _buildProductCard(context, state, loc, product);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(
    BuildContext context,
    AppState state,
    AppLocalizations loc,
    ProductModel product,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 1.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _showProductCustomizer(context, state, loc, product),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Food Image with Badge
            Stack(
              children: [
                Image.network(
                  product.imageUrl,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 180,
                    color: Colors.grey.shade200,
                    child: const Icon(Icons.fastfood, size: 50, color: Colors.grey),
                  ),
                ),
                if (product.isBestSeller)
                  Positioned(
                    top: 12,
                    left: loc.isArabic ? null : 12,
                    right: loc.isArabic ? 12 : null,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.warmGold,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        loc.isArabic ? 'الأكثر طلباً ⭐' : 'Best Seller ⭐',
                        style: const TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          loc.isArabic ? product.nameAr : product.nameEn,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: AppColors.charcoal,
                          ),
                        ),
                      ),
                      Text(
                        '${product.price.toStringAsFixed(0)} ${loc.translate('sar')}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryRed,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    loc.isArabic ? product.descriptionAr : product.descriptionEn,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade700, height: 1.3),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${product.calories} kcal',
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                      ),
                      ElevatedButton.icon(
                        onPressed: () => _showProductCustomizer(context, state, loc, product),
                        icon: const Icon(Icons.add_shopping_cart, size: 16),
                        label: Text(loc.translate('add_to_cart')),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showProductCustomizer(
    BuildContext context,
    AppState state,
    AppLocalizations loc,
    ProductModel product,
  ) {
    int qty = 1;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final total = product.price * qty;
            return Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    loc.isArabic ? product.nameAr : product.nameEn,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    loc.isArabic ? product.descriptionAr : product.descriptionEn,
                    style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
                  ),
                  const Divider(height: 32),
                  // Quantity Selector
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        loc.isArabic ? 'الكمية' : 'Quantity',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: qty > 1 ? () => setModalState(() => qty--) : null,
                            icon: const Icon(Icons.remove_circle_outline),
                            color: AppColors.primaryRed,
                          ),
                          Text(
                            '$qty',
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          IconButton(
                            onPressed: () => setModalState(() => qty++),
                            icon: const Icon(Icons.add_circle_outline),
                            color: AppColors.primaryRed,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Add Button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        state.addToCart(product, quantity: qty);
                        Navigator.pop(ctx);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              loc.isArabic
                                  ? 'تمت إضافة ${product.nameAr} إلى السلة'
                                  : 'Added ${product.nameEn} to cart',
                            ),
                            backgroundColor: AppColors.successGreen,
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      child: Text(
                        '${loc.translate('add_to_cart')} • ${total.toStringAsFixed(0)} ${loc.translate('sar')}',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
