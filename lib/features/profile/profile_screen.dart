import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state.dart';
import '../../theme/app_colors.dart';
import '../../localization/app_localizations.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);
    final loc = AppLocalizations.of(context);
    final user = state.currentUser;

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        title: Text(
          loc.isArabic ? 'الحساب والإعدادات' : 'Account & Settings',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // User Header Card
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: AppColors.primaryRed,
                      child: Text(
                        (user?.name.isNotEmpty == true ? user!.name[0] : 'C').toUpperCase(),
                        style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user?.name ?? 'California Guest',
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            user?.phone ?? '+966 50 123 4567',
                            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: AppColors.warmGold.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              '${user?.tier.toUpperCase() ?? 'SILVER'} MEMBER',
                              style: const TextStyle(
                                color: AppColors.warmGold,
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Settings Options List
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  // Language Toggle Tile
                  ListTile(
                    leading: const Icon(Icons.language, color: AppColors.primaryRed),
                    title: Text(loc.translate('language')),
                    subtitle: Text(state.isArabic ? 'العربية (Arabic)' : 'English'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => state.toggleLanguage(),
                  ),
                  const Divider(height: 1),

                  // Phone Authentication (OTP)
                  ListTile(
                    leading: const Icon(Icons.phone_android, color: Colors.blue),
                    title: Text(loc.translate('saudi_phone_label')),
                    subtitle: Text(user?.phone ?? '+966 50 123 4567'),
                    trailing: TextButton(
                      onPressed: () => _showOtpDialog(context, state, loc),
                      child: Text(loc.isArabic ? 'تغيير' : 'Change'),
                    ),
                  ),
                  const Divider(height: 1),

                  // Care Hotline
                  ListTile(
                    leading: const Icon(Icons.headset_mic, color: Colors.green),
                    title: Text(loc.isArabic ? 'خدمة العملاء في السعودية' : 'Saudi Care Hotline'),
                    subtitle: const Text('920000123 / care@californiaburger.sa'),
                  ),
                  const Divider(height: 1),

                  // Version Info
                  ListTile(
                    leading: const Icon(Icons.info_outline, color: Colors.grey),
                    title: const Text('The California Burger'),
                    subtitle: const Text('Version 1.0.0 (KSA Production Build)'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showOtpDialog(BuildContext context, AppState state, AppLocalizations loc) {
    final phoneController = TextEditingController(text: '0501234567');
    final otpController = TextEditingController(text: '123456');

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(loc.translate('login_title')),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: loc.translate('saudi_phone_label'),
                  hintText: '+966 5x xxx xxxx',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: otpController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: loc.translate('enter_otp'),
                  hintText: '123456',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(loc.isArabic ? 'إلغاء' : 'Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                final messenger = ScaffoldMessenger.of(context);
                final nav = Navigator.of(ctx);
                await state.loginWithOtp(phoneController.text, otpController.text);
                nav.pop();
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(loc.isArabic ? 'تم التحقق بنجاح!' : 'Authenticated successfully!'),
                    backgroundColor: AppColors.successGreen,
                  ),
                );
              },
              child: Text(loc.translate('verify_and_continue')),
            ),
          ],
        );
      },
    );
  }
}
