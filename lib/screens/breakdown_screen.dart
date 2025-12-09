import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:paypeek/controllers/salary_controller.dart';
import 'package:paypeek/widgets/breakdown_card.dart';
import 'package:paypeek/widgets/percentage_slider.dart';

class BreakdownScreen extends StatelessWidget {
  const BreakdownScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SalaryController salaryController = Get.find();

    // Matching theme colors with splash & input screen
    final Color gradientStart = const Color(0xFF1B1F3B); // Midnight blue
    final Color gradientEnd = const Color(0xFF0F2027); // Deep teal-black
    final Color accentColor = const Color(0xFF6C63FF); // Soft purple
    final Color textColor = Colors.white;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [gradientStart, gradientEnd],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // App Bar Style Title
                Text(
                  'Salary Breakdown',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                    letterSpacing: 1.1,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),

                Text(
                  'Your Salary Breakdown',
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),

                Obx(() => Text(
                      '${salaryController.currency.value} ${salaryController.salary.value.toStringAsFixed(2)}',
                      style: GoogleFonts.poppins(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: accentColor,
                      ),
                      textAlign: TextAlign.center,
                    )),
                const SizedBox(height: 28),

                // Breakdown Cards
                const BreakdownCard(
                  title: 'Tax',
                  icon: Icons.account_balance,
                  color: Colors.deepPurple,
                ),
                const SizedBox(height: 16),
                const BreakdownCard(
                  title: 'Savings',
                  icon: Icons.savings,
                  color: Colors.amber,
                ),
                const SizedBox(height: 16),
                const BreakdownCard(
                  title: 'Expenses',
                  icon: Icons.shopping_bag,
                  color: Colors.pink,
                ),
                const SizedBox(height: 16),
                BreakdownCard(
                  title: 'Net Income',
                  icon: Icons.account_balance_wallet,
                  color: Colors.green,
                  isNetIncome: true,
                ),

                const SizedBox(height: 28),

                // Sliders
                const PercentageSlider(title: 'Tax', color: Colors.deepPurple),
                const SizedBox(height: 16),
                const PercentageSlider(title: 'Savings', color: Colors.amber),

                const SizedBox(height: 24),

                // Smart Suggestions (Animated)
                Obx(() => AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: salaryController.showSuggestions.value
                          ? _buildSuggestions(accentColor)
                          : const SizedBox.shrink(),
                    )),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSuggestions(Color accent) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accent.withOpacity(0.3), width: 1),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Smart Suggestions',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: accent,
            ),
          ),
          const SizedBox(height: 12),
          const Divider(color: Colors.white24),
          const SizedBox(height: 12),
          _buildSuggestionItem(
            'Save First',
            'Try to save at least 10-20% of your income before spending.',
            Icons.savings,
            accent,
          ),
          const SizedBox(height: 12),
          _buildSuggestionItem(
            'Housing Budget',
            'Keep housing costs below 30% of your net income.',
            Icons.home,
            accent,
          ),
          const SizedBox(height: 12),
          _buildSuggestionItem(
            'Debt Management',
            'Limit debt payments to less than 20% of your net income.',
            Icons.credit_card,
            accent,
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionItem(
      String title, String text, IconData icon, Color accent) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 22, color: accent),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                text,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
