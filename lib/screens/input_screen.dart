import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:paypeek/controllers/salary_controller.dart';
import 'breakdown_screen.dart';

class InputScreen extends StatelessWidget {
  const InputScreen({super.key});

  final Map<String, String> currencySymbols = const {
    'USD': '\$',
    'PKR': '₨',
    'EUR': '€',
    'GBP': '£',
    'JPY': '¥',
    'CAD': '\$',
    'AUD': '\$',
  };

  @override
  Widget build(BuildContext context) {
    final SalaryController salaryController = Get.find();

    final TextEditingController salaryInputController = TextEditingController(
      text: salaryController.salary.value > 0
          ? salaryController.salary.value.toStringAsFixed(2)
          : '',
    );

    // Matching splash screen colors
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
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              children: [
                // App Title
                Text(
                  'PayTrack',
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 20),

                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 12),
                        Text(
                          'Enter Your Monthly Salary',
                          style: GoogleFonts.poppins(
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            color: textColor,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 32),

                        // Salary Input Field
                        Obx(() {
                          String selectedCurrency =
                              salaryController.currency.value;
                          String symbol =
                              currencySymbols[selectedCurrency] ?? '';

                          return TextFormField(
                            controller: salaryInputController,
                            keyboardType: TextInputType.number,
                            style: GoogleFonts.poppins(
                              color: textColor,
                              fontSize: 16,
                            ),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white.withOpacity(0.05),
                              labelText: 'Salary ($selectedCurrency)',
                              labelStyle: GoogleFonts.poppins(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                              prefixIcon: Padding(
                                padding: const EdgeInsets.only(left: 12, top: 14),
                                child: Text(
                                  symbol,
                                  style: GoogleFonts.poppins(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: accentColor,
                                  ),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: accentColor.withOpacity(0.6),
                                  width: 1,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: accentColor,
                                  width: 2,
                                ),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 18,
                              ),
                            ),
                            onChanged: (value) {
                              final parsedValue =
                                  double.tryParse(value) ?? 0.0;
                              salaryController.salary.value = parsedValue;
                            },
                          );
                        }),

                        const SizedBox(height: 20),

                        Obx(
                          () => Text(
                            'Selected Currency: ${salaryController.currency.value}',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.white70,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Calculate Button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      if (salaryController.salary.value > 0) {
                        salaryController.saveData();
                        Get.to(() => const BreakdownScreen());
                      } else {
                        Get.snackbar(
                          'Error',
                          'Please enter a valid salary amount',
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: Colors.redAccent,
                          colorText: Colors.white,
                          margin: const EdgeInsets.all(12),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accentColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      shadowColor: accentColor.withOpacity(0.5),
                      elevation: 6,
                    ),
                    child: Text(
                      'Calculate Breakdown',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: textColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
