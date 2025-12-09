import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:paypeek/controllers/salary_controller.dart';

class BreakdownCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final bool isNetIncome;

  const BreakdownCard({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    this.isNetIncome = false,
  });

  @override
  Widget build(BuildContext context) {
    final SalaryController salaryController = Get.find();

    return Obx(() {
      final amount = isNetIncome
          ? salaryController.netIncome
          : title == 'Tax'
              ? salaryController.taxAmount
              : title == 'Savings'
                  ? salaryController.savingsAmount
                  : salaryController.expensesAmount;

      final percentage = isNetIncome
          ? 100 - salaryController.taxPercentage.value
          : title == 'Tax'
              ? salaryController.taxPercentage.value
              : title == 'Savings'
                  ? salaryController.savingsPercentage.value
                  : salaryController.expensesPercentage.value;

      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B), // matches your other cards
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: color.withOpacity(0.15),
                        boxShadow: [
                          BoxShadow(
                            color: color.withOpacity(0.4),
                            blurRadius: 8,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: Icon(icon, color: color, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Text(
                  '${percentage.toStringAsFixed(1)}%',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: color,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // Progress Bar
            TweenAnimationBuilder(
              tween: Tween<double>(begin: 0, end: percentage / 100),
              duration: const Duration(milliseconds: 700),
              builder: (context, double value, _) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: value,
                    backgroundColor: color.withOpacity(0.1),
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                    minHeight: 10, // slightly thicker
                  ),
                );
              },
            ),

            const SizedBox(height: 14),

            // Amount Display
            Text(
              '${salaryController.currency.value} ${amount.toStringAsFixed(2)}',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
                shadows: [
                  Shadow(
                    color: color.withOpacity(0.5),
                    blurRadius: 8,
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}
