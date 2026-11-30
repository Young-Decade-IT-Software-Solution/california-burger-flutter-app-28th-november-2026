import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state.dart';
import '../../theme/app_colors.dart';
import '../../localization/app_localizations.dart';

class ComplaintsScreen extends StatefulWidget {
  const ComplaintsScreen({super.key});

  @override
  State<ComplaintsScreen> createState() => _ComplaintsScreenState();
}

class _ComplaintsScreenState extends State<ComplaintsScreen> {
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _detailsController = TextEditingController();
  String? _selectedBranchName;

  @override
  void dispose() {
    _subjectController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);
    final loc = AppLocalizations.of(context);

    if (_selectedBranchName == null && state.branches.isNotEmpty) {
      _selectedBranchName = loc.isArabic ? state.branches.first.nameAr : state.branches.first.nameEn;
    }

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        title: Text(
          loc.translate('complaints_inquiries'),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Complaint Form Card
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.support_agent, color: AppColors.primaryRed, size: 28),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            loc.translate('submit_complaint'),
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      loc.isArabic
                          ? 'نحن هنا للاستماع إليك وتطوير تجربتك دائماً في كاليفورنيا برجر.'
                          : 'Your feedback matters. Our management directly reviews all inquiries.',
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                    ),
                    const Divider(height: 24),

                    // Branch Picker
                    Text(loc.translate('select_branch'), style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    DropdownButtonFormField<String>(
                      value: _selectedBranchName,
                      items: state.branches.map((b) {
                        final name = loc.isArabic ? b.nameAr : b.nameEn;
                        return DropdownMenuItem(value: name, child: Text(name));
                      }).toList(),
                      onChanged: (val) => setState(() => _selectedBranchName = val),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: AppColors.lightBackground,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Subject
                    Text(loc.translate('complaint_subject'), style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _subjectController,
                      decoration: InputDecoration(
                        hintText: loc.isArabic ? 'مثال: جودة الطعام، تأخير الطلب' : 'e.g. Food quality, order delivery',
                        filled: true,
                        fillColor: AppColors.lightBackground,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Details
                    Text(loc.translate('complaint_details'), style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _detailsController,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText: loc.isArabic ? 'اكتب تفاصيل ملاحظتك هنا...' : 'Provide complete details of your experience...',
                        filled: true,
                        fillColor: AppColors.lightBackground,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Submit Button
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          if (_subjectController.text.trim().isEmpty || _detailsController.text.trim().isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(loc.isArabic ? 'يرجى ملء جميع الحقول' : 'Please fill all fields'),
                                backgroundColor: AppColors.errorRed,
                              ),
                            );
                            return;
                          }

                          state.submitComplaint(
                            branchName: _selectedBranchName ?? 'Al Olaya',
                            subject: _subjectController.text.trim(),
                            description: _detailsController.text.trim(),
                          );

                          _subjectController.clear();
                          _detailsController.clear();

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(loc.translate('complaint_submitted')),
                              backgroundColor: AppColors.successGreen,
                            ),
                          );
                        },
                        child: Text(
                          loc.isArabic ? 'إرسال الملاحظة' : 'Submit Feedback',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // History of Complaints
            if (state.complaints.isNotEmpty) ...[
              Text(
                loc.isArabic ? 'سجل الشكاوى والملاحظات' : 'My Previous Feedback',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ...state.complaints.map((c) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              c.complaintNumber,
                              style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryRed),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.blue.shade50,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                c.status.toUpperCase(),
                                style: TextStyle(color: Colors.blue.shade800, fontSize: 11, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(c.subject, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        const SizedBox(height: 4),
                        Text(c.description, style: TextStyle(color: Colors.grey.shade700, fontSize: 13)),
                        const SizedBox(height: 8),
                        Text(
                          '${loc.isArabic ? 'الفرع' : 'Branch'}: ${c.branchName}',
                          style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ],
        ),
      ),
    );
  }
}
