import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/app_colors.dart';
import '../localization/app_localizations.dart';
import '../features/menu/menu_screen.dart';
import '../features/branches/branches_screen.dart';
import '../features/waitlist/waitlist_screen.dart';
import '../features/delivery/delivery_screen.dart';
import '../features/loyalty/loyalty_screen.dart';
import '../features/merchandise/merchandise_screen.dart';
import '../features/complaints/complaints_screen.dart';
import '../features/games/games_screen.dart';
import '../features/profile/profile_screen.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  void _navigateToIndex(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);
    final loc = AppLocalizations.of(context);

    final List<Widget> screens = [
      const MenuScreen(),
      WaitlistScreen(onPlayGames: () => _navigateToIndex(4)), // jumps to games
      const DeliveryScreen(),
      const LoyaltyScreen(),
      const MoreHubScreen(),
    ];

    final cartCount = state.cart.fold<int>(0, (sum, item) => sum + item.quantity);
    final hasActiveTicket = state.activeWaitlistTicket != null;

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primaryRed,
        unselectedItemColor: Colors.grey.shade600,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.restaurant_menu),
            label: loc.translate('nav_menu'),
          ),
          BottomNavigationBarItem(
            icon: Badge(
              isLabelVisible: hasActiveTicket,
              label: const Text('1'),
              child: const Icon(Icons.format_list_numbered),
            ),
            label: loc.translate('nav_waitlist'),
          ),
          BottomNavigationBarItem(
            icon: Badge(
              isLabelVisible: cartCount > 0,
              label: Text('$cartCount'),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
            label: loc.translate('nav_orders'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.military_tech_outlined),
            label: loc.translate('nav_loyalty'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.grid_view),
            label: loc.translate('nav_more'),
          ),
        ],
      ),
    );
  }
}

class MoreHubScreen extends StatelessWidget {
  const MoreHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        title: Text(loc.translate('nav_more'), style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildHubTile(
            context,
            icon: Icons.storefront,
            color: AppColors.primaryRed,
            title: loc.translate('branches'),
            subtitle: loc.isArabic ? 'فروعنا، خرائط جوجل وتقييمات الفروع' : 'Locations, Google Maps & Reviews',
            destination: const BranchesScreen(),
          ),
          _buildHubTile(
            context,
            icon: Icons.sports_esports,
            color: AppColors.accentAmber,
            title: loc.translate('interactive_games'),
            subtitle: loc.isArabic ? 'العب أثناء الانتظار واكسب نقاط ولاء' : 'Play games while waiting & win rewards',
            destination: const GamesScreen(),
          ),
          _buildHubTile(
            context,
            icon: Icons.checkroom,
            color: Colors.deepPurple,
            title: loc.translate('merchandise_store'),
            subtitle: loc.isArabic ? 'متجر الملابس والإكسسوارات الرسمية' : 'Official apparel, hoodies & accessories',
            destination: const MerchandiseScreen(),
          ),
          _buildHubTile(
            context,
            icon: Icons.support_agent,
            color: Colors.teal,
            title: loc.translate('complaints_inquiries'),
            subtitle: loc.isArabic ? 'إرسال ملاحظة أو شكوى لإدارة المطعم' : 'Direct feedback and complaints to care team',
            destination: const ComplaintsScreen(),
          ),
          _buildHubTile(
            context,
            icon: Icons.person_outline,
            color: Colors.blueGrey,
            title: loc.isArabic ? 'الملف الشخصي واللغة' : 'Profile & Language',
            subtitle: loc.isArabic ? 'تبديل اللغة وإعدادات الحساب' : 'Switch EN/AR, phone number & settings',
            destination: const ProfileScreen(),
          ),
        ],
      ),
    );
  }

  Widget _buildHubTile(
    BuildContext context, {
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required Widget destination,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 26),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        subtitle: Text(subtitle, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => destination));
        },
      ),
    );
  }
}
