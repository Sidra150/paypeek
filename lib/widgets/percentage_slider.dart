import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:paypeek/controllers/salary_controller.dart';

class PercentageSlider extends StatelessWidget {
  final String title;
  final Color color;

  const PercentageSlider({
    super.key,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final SalaryController salaryController = Get.find();

    return Obx(() {
      final currentValue = title == 'Tax'
          ? salaryController.taxPercentage.value
          : salaryController.savingsPercentage.value;

      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B), // Matches card color from Settings
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.25),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title and Value
            Text(
              '$title Percentage: ${currentValue.toStringAsFixed(1)}%',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                shadows: [
                  Shadow(
                    color: color.withOpacity(0.5),
                    blurRadius: 6,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Slider
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 4,
                activeTrackColor: color,
                inactiveTrackColor: color.withOpacity(0.3),
                thumbColor: color,
                overlayColor: color.withOpacity(0.15),
                thumbShape:
                    const RoundSliderThumbShape(enabledThumbRadius: 10),
                overlayShape:
                    const RoundSliderOverlayShape(overlayRadius: 18),
              ),
              child: Slider(
                value: currentValue,
                min: 0,
                max: 50,
                divisions: 100,
                label: "${currentValue.toStringAsFixed(1)}%",
                onChanged: (value) {
                  if (title == 'Tax') {
                    salaryController.updatePercentages(
                      value,
                      salaryController.savingsPercentage.value,
                    );
                  } else {
                    salaryController.updatePercentages(
                      salaryController.taxPercentage.value,
                      value,
                    );
                  }
                },
              ),
            ),
          ],
        ),
      );
    });
  }
}
