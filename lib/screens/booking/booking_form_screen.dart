import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/top_bar.dart';
import '../../widgets/gold_button.dart';
import '../../data/app_data.dart';

class BookingFormScreen extends StatefulWidget {
  const BookingFormScreen({super.key});

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  String? _selectedPackage;
  bool _packageExpanded = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_nameCtrl.text.isEmpty ||
        _phoneCtrl.text.isEmpty ||
        _selectedPackage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please fill all fields')));
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.card,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: AppColors.gold)),
        title: const Icon(Icons.check_circle, color: AppColors.gold, size: 60),
        content: const Text(
          'Booking Confirmed!\nWe will call you shortly.',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textPrimary, fontSize: 16),
        ),
        actions: [
          Center(
            child: TextButton(
              onPressed: () {
                Navigator.pop(context); // close dialog
                Navigator.pop(context); // close form
              },
              child: const Text('Back to Home',
                  style: TextStyle(
                      color: AppColors.gold,
                      fontWeight: FontWeight.w800,
                      fontSize: 16)),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const TopBar(title: 'GoldenBezz', showBack: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLabel('Name'),
            const SizedBox(height: 8),
            _buildTextField(controller: _nameCtrl, hint: 'Enter your name...'),
            const SizedBox(height: 20),
            _buildLabel('Phone'),
            const SizedBox(height: 8),
            _buildTextField(
                controller: _phoneCtrl,
                hint: 'Enter your phone',
                keyboard: TextInputType.phone),
            const SizedBox(height: 20),
            _buildLabel('Package'),
            const SizedBox(height: 8),
            _buildPackageSelector(),
            const SizedBox(height: 48),
            GoldButton(label: 'Book Now', onPressed: _submit),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(text,
        style: const TextStyle(
            color: AppColors.gold, fontWeight: FontWeight.w700, fontSize: 14));
  }

  Widget _buildTextField(
      {required TextEditingController controller,
      required String hint,
      TextInputType keyboard = TextInputType.text}) {
    return TextField(
      controller: controller,
      keyboardType: keyboard,
      style: const TextStyle(color: AppColors.textPrimary),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: AppColors.textSecondary),
        filled: true,
        fillColor: AppColors.card,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.gold, width: 1.5),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
    );
  }

  Widget _buildPackageSelector() {
    final labels = AppData.prices.map((p) => p.label).toList();
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: _packageExpanded ? AppColors.gold : AppColors.divider,
          width: _packageExpanded ? 1.5 : 1.0,
        ),
      ),
      child: Column(
        children: [
          // Header row — shows selected or blank, with chevron
          GestureDetector(
            onTap: () =>
                setState(() => _packageExpanded = !_packageExpanded),
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _selectedPackage ?? '',
                      style: const TextStyle(
                          color: AppColors.textPrimary, fontSize: 15),
                    ),
                  ),
                  Icon(
                    _packageExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: AppColors.gold,
                  ),
                ],
              ),
            ),
          ),
          if (_packageExpanded) ...[
            const Divider(height: 1, color: AppColors.divider),
            ...labels.asMap().entries.map((entry) {
              final i = entry.key;
              final label = entry.value;
              return Column(
                children: [
                  GestureDetector(
                    onTap: () => setState(() {
                      _selectedPackage = label;
                      _packageExpanded = false;
                    }),
                    behavior: HitTestBehavior.opaque,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 14),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          label,
                          style: const TextStyle(
                              color: AppColors.textPrimary, fontSize: 15),
                        ),
                      ),
                    ),
                  ),
                  if (i < labels.length - 1)
                    const Divider(
                        height: 1,
                        color: AppColors.divider,
                        indent: 20,
                        endIndent: 20),
                ],
              );
            }),
          ],
        ],
      ),
    );
  }

}
