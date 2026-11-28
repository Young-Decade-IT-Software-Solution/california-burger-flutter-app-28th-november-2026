import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state.dart';
import '../../theme/app_colors.dart';
import '../../localization/app_localizations.dart';

class DeliveryScreen extends StatefulWidget {
  const DeliveryScreen({super.key});

  @override
  State<DeliveryScreen> createState() => _DeliveryScreenState();
}

class _DeliveryScreenState extends State<DeliveryScreen> {
  final TextEditingController _voucherController = TextEditingController();
  final TextEditingController _addressController = TextEditingController(
    text: 'King Fahd Rd, Al Olaya, Riyadh, Saudi Arabia',
  );
  String _selectedPaymentMethod = 'cash_on_delivery';

  @override
  void dispose() {
    _voucherController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);
    final loc = AppLocalizations.of(context);

    if (state.cart.isEmpty) {
      return Scaffold(
        backgroundColor: AppColors.lightBackground,
        appBar: AppBar(
          title: Text(loc.translate('cart'), style: const TextStyle(fontWeight: FontWeight.bold)),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey),
              const SizedBox(height: 16),
              Text(
                loc.isArabic ? 'سلة الطلبات فارغة' : 'Your cart is empty',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.charcoal),
              ),
              const SizedBox(height: 8),
              Text(
                loc.isArabic ? 'تصفح قائمة الطعام وأضف ألذ برجر وبطاطس!' : 'Browse the menu and add delicious smashed burgers!',
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        title: Text(loc.translate('cart'), style: const TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.grey),
            tooltip: 'Clear Cart',
            onPressed: () => state.clearCart(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cart Items List
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.all(12),
                itemCount: state.cart.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  final item = state.cart[index];
                  return Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          item.product.imageUrl,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: 60,
                            height: 60,
                            color: Colors.grey.shade200,
                            child: const Icon(Icons.fastfood, color: Colors.grey),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              loc.isArabic ? item.product.nameAr : item.product.nameEn,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${item.product.price.toStringAsFixed(0)} ${loc.translate('sar')}',
                              style: const TextStyle(color: AppColors.primaryRed, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      // Quantity Buttons
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove_circle_outline, size: 20),
                            color: AppColors.primaryRed,
                            onPressed: () => state.updateCartQuantity(index, item.quantity - 1),
                          ),
                          Text('${item.quantity}', style: const TextStyle(fontWeight: FontWeight.bold)),
                          IconButton(
                            icon: const Icon(Icons.add_circle_outline, size: 20),
                            color: AppColors.primaryRed,
                            onPressed: () => state.updateCartQuantity(index, item.quantity + 1),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // Delivery Address Card
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.location_on, color: AppColors.primaryRed),
                        const SizedBox(width: 8),
                        Text(
                          loc.isArabic ? 'عنوان التوصيل (المملكة العربية السعودية)' : 'Delivery Address (Saudi Arabia)',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _addressController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: AppColors.lightBackground,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Voucher Code
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _voucherController,
                        textCapitalization: TextCapitalization.characters,
                        decoration: InputDecoration(
                          hintText: loc.isArabic ? 'كود الخصم (جرب CALI15)' : 'Promo Code (try CALI15)',
                          filled: true,
                          fillColor: AppColors.lightBackground,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {
                        state.applyVoucher(_voucherController.text);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              state.voucherDiscount > 0
                                  ? (loc.isArabic ? 'تم تطبيق كود الخصم!' : 'Voucher CALI15 Applied!')
                                  : (loc.isArabic ? 'كود غير صحيح' : 'Invalid Voucher Code'),
                            ),
                            backgroundColor: state.voucherDiscount > 0 ? AppColors.successGreen : AppColors.errorRed,
                          ),
                        );
                      },
                      child: Text(loc.isArabic ? 'تطبيق' : 'Apply'),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Payment Method (Direct delivery fulfillment - no payment gateway)
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      loc.isArabic ? 'طريقة الدفع عند التوصيل' : 'Delivery Payment Method',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                    const SizedBox(height: 8),
                    _buildPaymentOption(
                      'cash_on_delivery',
                      loc.isArabic ? 'الدفع عند الاستلام (نقداً أو بالبطاقة عند الباب)' : 'Pay on Delivery (Cash or Card upon receipt)',
                      '💵',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Bill & VAT Breakdown (ZATCA compliant)
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _buildBillRow(loc.translate('subtotal'), '${state.cartSubtotal.toStringAsFixed(2)} ${loc.translate('sar')}'),
                    if (state.voucherDiscount > 0)
                      _buildBillRow(
                        loc.isArabic ? 'الخصم (CALI15)' : 'Discount (CALI15)',
                        '-${state.voucherDiscount.toStringAsFixed(2)} ${loc.translate('sar')}',
                        color: AppColors.successGreen,
                      ),
                    _buildBillRow(loc.translate('delivery_fee'), '${state.cartDeliveryFee.toStringAsFixed(2)} ${loc.translate('sar')}'),
                    _buildBillRow(loc.translate('vat_15'), '${state.cartVatAmount.toStringAsFixed(2)} ${loc.translate('sar')}'),
                    const Divider(height: 20),
                    _buildBillRow(
                      loc.translate('total'),
                      '${state.cartTotal.toStringAsFixed(2)} ${loc.translate('sar')}',
                      isBold: true,
                      fontSize: 18,
                      color: AppColors.primaryRed,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Checkout Button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  state.checkoutOrder(
                    address: _addressController.text.trim(),
                    paymentMethod: _selectedPaymentMethod,
                  );
                  _showOrderSuccessDialog(context, state, loc);
                },
                child: Text(
                  '${loc.translate('checkout')} • ${state.cartTotal.toStringAsFixed(2)} ${loc.translate('sar')}',
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentOption(String key, String label, String icon) {
    final isSelected = _selectedPaymentMethod == key;
    return InkWell(
      onTap: () => setState(() => _selectedPaymentMethod = key),
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryRed.withOpacity(0.05) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 8.0),
        child: Row(
          children: [
            Text(icon, style: const TextStyle(fontSize: 20)),
            const SizedBox(width: 10),
            Expanded(child: Text(label, style: TextStyle(fontWeight: isSelected ? FontWeight.bold : FontWeight.w500))),
            Radio<String>(
              value: key,
              groupValue: _selectedPaymentMethod,
              activeColor: AppColors.primaryRed,
              onChanged: (val) {
                if (val != null) setState(() => _selectedPaymentMethod = val);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBillRow(String label, String value, {bool isBold = false, double fontSize = 14, Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: fontSize, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
          Text(
            value,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: color ?? AppColors.charcoal,
            ),
          ),
        ],
      ),
    );
  }

  void _showOrderSuccessDialog(BuildContext context, AppState state, AppLocalizations loc) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle, color: AppColors.successGreen, size: 64),
              const SizedBox(height: 16),
              Text(
                loc.translate('order_confirmed'),
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                '${loc.translate('ticket_number')}: ${state.lastPlacedOrder?['orderNumber'] ?? 'TCB-2026'}',
                style: const TextStyle(color: AppColors.primaryRed, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              // Order Fulfillment Notice
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.delivery_dining, size: 48, color: AppColors.primaryRed),
                    const SizedBox(height: 6),
                    Text(
                      loc.isArabic ? 'طلبك قيد التحضير والتوصيل' : 'Your order is being prepared',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      loc.isArabic ? 'الوقت المتوقع للتوصيل: ٣٠ - ٤٥ دقيقة' : 'Estimated delivery time: 30 - 45 mins',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: Text(loc.isArabic ? 'حسناً' : 'Done'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
