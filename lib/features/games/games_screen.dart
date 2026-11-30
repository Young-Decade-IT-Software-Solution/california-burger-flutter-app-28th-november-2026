import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state.dart';
import '../../theme/app_colors.dart';
import '../../localization/app_localizations.dart';

class GamesScreen extends StatefulWidget {
  const GamesScreen({super.key});

  @override
  State<GamesScreen> createState() => _GamesScreenState();
}

class _GamesScreenState extends State<GamesScreen> {
  bool _isPlaying = false;
  int _score = 0;
  double _catcherX = 0.5; // 0.0 to 1.0
  double _ingredientX = 0.5;
  double _ingredientY = 0.0;
  String _currentIngredient = '🍔';
  Timer? _gameTimer;

  final List<String> _ingredients = ['🍔', '🥩', '🧀', '🍅', '🥬', '🥓'];

  void _startGame() {
    setState(() {
      _isPlaying = true;
      _score = 0;
      _ingredientY = 0.0;
      _ingredientX = Random().nextDouble();
      _currentIngredient = _ingredients[Random().nextInt(_ingredients.length)];
    });

    _gameTimer?.cancel();
    _gameTimer = Timer.periodic(const Duration(milliseconds: 40), (timer) {
      if (!mounted) return;
      setState(() {
        _ingredientY += 0.035;

        // Check if caught by tray
        if (_ingredientY >= 0.82 && _ingredientY <= 0.90) {
          if ((_ingredientX - _catcherX).abs() < 0.18) {
            _score += 10;
            // Spawn next item
            _ingredientY = 0.0;
            _ingredientX = Random().nextDouble();
            _currentIngredient = _ingredients[Random().nextInt(_ingredients.length)];
          }
        }

        // Missed item
        if (_ingredientY > 1.0) {
          _ingredientY = 0.0;
          _ingredientX = Random().nextDouble();
          _currentIngredient = _ingredients[Random().nextInt(_ingredients.length)];
        }
      });
    });
  }

  void _finishGame(AppState state, AppLocalizations loc) {
    _gameTimer?.cancel();
    setState(() => _isPlaying = false);

    // Award loyalty points based on score
    final earnedPoints = (_score / 2).floor();
    if (earnedPoints > 0) {
      state.awardGamePoints(earnedPoints);
    }

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(
            loc.isArabic ? 'تهانينا! 🎉' : 'Great Game! 🎉',
            textAlign: TextAlign.center,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${loc.translate('score')}: $_score',
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.primaryRed),
              ),
              const SizedBox(height: 12),
              if (earnedPoints > 0) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('⭐', style: TextStyle(fontSize: 20)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          loc.isArabic
                              ? 'ربحت $earnedPoints نقطة ولاء جديدة!'
                              : 'You earned $earnedPoints Loyalty Points!',
                          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  loc.isArabic
                      ? 'تمت إضافة النقاط مباشرة إلى حسابك للاستمتاع بها!'
                      : 'Points were added directly to your rewards wallet!',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(loc.isArabic ? 'إغلاق' : 'Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _gameTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);
    final loc = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        title: Text(
          loc.translate('interactive_games'),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: !_isPlaying
          ? _buildLobby(context, state, loc)
          : _buildGameCanvas(context, state, loc),
    );
  }

  Widget _buildLobby(BuildContext context, AppState state, AppLocalizations loc) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('🍔', style: TextStyle(fontSize: 70)),
          const SizedBox(height: 16),
          Text(
            loc.translate('burger_stack_title'),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.charcoal),
          ),
          const SizedBox(height: 10),
          Text(
            loc.translate('game_instructions'),
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
          ),
          const SizedBox(height: 30),
          // Rewards Card Info
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    const Text('🏆', style: TextStyle(fontSize: 24)),
                    const SizedBox(height: 4),
                    Text(
                      loc.isArabic ? 'اكسب نقاط' : 'Earn Points',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                    Text(
                      loc.isArabic ? 'تضاف لحسابك' : 'Instant deposit',
                      style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                    ),
                  ],
                ),
                Column(
                  children: [
                    const Text('🎟️', style: TextStyle(fontSize: 24)),
                    const SizedBox(height: 4),
                    Text(
                      loc.isArabic ? 'قسائم خصم' : 'Unlock Vouchers',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                    Text(
                      loc.isArabic ? 'حتى ١٥٪' : 'Up to 15% off',
                      style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: _startGame,
              child: Text(
                loc.translate('play_now'),
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGameCanvas(BuildContext context, AppState state, AppLocalizations loc) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;

        return Stack(
          children: [
            // Game Background
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2B2B2B), Color(0xFF191919)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),

            // Top HUD (Score & Finish)
            Positioned(
              top: 16,
              left: 16,
              right: 16,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.primaryRed,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${loc.translate('score')}: $_score',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => _finishGame(state, loc),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.white24),
                    child: Text(loc.isArabic ? 'إنهاء' : 'Finish'),
                  ),
                ],
              ),
            ),

            // Falling Ingredient
            Positioned(
              left: (_ingredientX * (w - 50)).clamp(0.0, w - 50),
              top: _ingredientY * h,
              child: Text(
                _currentIngredient,
                style: const TextStyle(fontSize: 42),
              ),
            ),

            // Catcher Tray
            Positioned(
              left: (_catcherX * (w - 100)).clamp(0.0, w - 100),
              bottom: 40,
              child: GestureDetector(
                onHorizontalDragUpdate: (details) {
                  setState(() {
                    _catcherX += details.delta.dx / w;
                    _catcherX = _catcherX.clamp(0.0, 1.0);
                  });
                },
                child: Container(
                  width: 100,
                  height: 28,
                  decoration: BoxDecoration(
                    color: AppColors.warmGold,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.white, width: 2),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.4), blurRadius: 6),
                    ],
                  ),
                  child: const Center(
                    child: Text(
                      '🧺 TRAY',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.black87),
                    ),
                  ),
                ),
              ),
            ),

            // Touch Area Slider for easy play
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: 120,
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onPanUpdate: (details) {
                  setState(() {
                    _catcherX = (details.localPosition.dx / w).clamp(0.0, 1.0);
                  });
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
