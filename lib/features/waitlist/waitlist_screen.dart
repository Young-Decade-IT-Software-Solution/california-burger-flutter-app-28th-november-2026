import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state.dart';
import '../../theme/app_colors.dart';
import '../../localization/app_localizations.dart';
import '../../models/models.dart';

class WaitlistScreen extends StatefulWidget {
  final VoidCallback? onPlayGames;

  const WaitlistScreen({super.key, this.onPlayGames});

  @override
  State<WaitlistScreen> createState() => _WaitlistScreenState();
}

class _WaitlistScreenState extends State<WaitlistScreen> {
  int _partySize = 2;
  final TextEditingController _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);
    final loc = AppLocalizations.of(context);
    final ticket = state.activeWaitlistTicket;

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        title: Text(
          loc.translate('nav_waitlist'),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: ticket != null
            ? _buildActiveTicketView(context, state, loc, ticket)
            : _buildJoinWaitlistForm(context, state, loc),
      ),
    );
  }

  Widget _buildActiveTicketView(
    BuildContext context,
    AppState state,
    AppLocalizations loc,
    dynamic ticket,
  ) {
    return Column(
      children: [
        // Live Ticket Card
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 3,
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        loc.isArabic ? ticket.branchNameAr : ticket.branchNameEn,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        loc.isArabic ? 'في الانتظار' : 'Waiting in Queue',
                        style: TextStyle(color: Colors.green.shade800, fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                // Ticket Number
                Text(
                  loc.translate('ticket_number'),
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                ),
                const SizedBox(height: 4),
                Text(
                  ticket.ticketNumber,
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryRed,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 24),
                const Divider(),
                const SizedBox(height: 16),
                // Queue Position & Estimated Time
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Text(
                          loc.translate('guests_ahead'),
                          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${ticket.queuePosition - 1}',
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.charcoal),
                        ),
                      ],
                    ),
                    Container(height: 40, width: 1, color: AppColors.borderSubtle),
                    Column(
                      children: [
                        Text(
                          loc.translate('est_wait_time'),
                          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '~${ticket.estimatedWaitMinutes} ${loc.isArabic ? 'دقيقة' : 'min'}',
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.accentAmber),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  loc.translate('table_ready_msg'),
                  style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Play Mini-Games Banner while waiting!
        Card(
          color: AppColors.charcoal,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Row(
              children: [
                const Text('🍔', style: TextStyle(fontSize: 36)),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        loc.translate('interactive_games'),
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        loc.translate('game_instructions'),
                        style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: widget.onPlayGames,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryRed,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  child: Text(
                    loc.isArabic ? 'العب الآن' : 'Play',
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Cancel Ticket Button
        TextButton.icon(
          onPressed: () {
            state.cancelWaitlist();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(loc.isArabic ? 'تم إلغاء التذكرة' : 'Waitlist ticket cancelled')),
            );
          },
          icon: const Icon(Icons.cancel_outlined, color: Colors.grey),
          label: Text(
            loc.translate('cancel_waitlist'),
            style: const TextStyle(color: Colors.grey),
          ),
        ),
      ],
    );
  }

  Widget _buildJoinWaitlistForm(
    BuildContext context,
    AppState state,
    AppLocalizations loc,
  ) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              loc.translate('join_waitlist'),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              loc.isArabic
                  ? 'انضم إلى قائمة الانتظار الحية واستمتع بوقتك حتى يحين دورك!'
                  : 'Join the live queue and relax until your table is ready.',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
            ),
            const Divider(height: 28),

            // Branch Selector
            Text(
              loc.translate('select_branch'),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<BranchModel>(
              value: state.selectedBranch,
              items: state.branches.map((b) {
                return DropdownMenuItem(
                  value: b,
                  child: Text(loc.isArabic ? b.nameAr : b.nameEn),
                );
              }).toList(),
              onChanged: (b) {
                if (b != null) state.selectBranch(b);
              },
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.lightBackground,
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),

            const SizedBox(height: 18),

            // Party Size Selector
            Text(
              '${loc.translate('party_size')}: $_partySize',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [1, 2, 3, 4, 5, 6].map((count) {
                  final isSel = _partySize == count;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: ChoiceChip(
                      label: Text('$count'),
                      selected: isSel,
                      selectedColor: AppColors.primaryRed,
                      labelStyle: TextStyle(
                        color: isSel ? Colors.white : AppColors.charcoal,
                        fontWeight: FontWeight.bold,
                      ),
                      onSelected: (_) => setState(() => _partySize = count),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 18),

            // Guest Name
            Text(
              loc.isArabic ? 'اسم الضيف' : 'Guest Name',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                hintText: state.currentUser?.name ?? 'Fahad Al-Otaibi',
                filled: true,
                fillColor: AppColors.lightBackground,
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),

            const SizedBox(height: 24),

            // Submit Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  final name = _nameController.text.trim().isEmpty
                      ? (state.currentUser?.name ?? 'Valued Guest')
                      : _nameController.text.trim();
                  state.joinWaitlist(partySize: _partySize, guestName: name);
                },
                child: Text(
                  loc.translate('join_waitlist'),
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
