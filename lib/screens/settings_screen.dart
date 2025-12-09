import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:paypeek/controllers/salary_controller.dart';
import 'package:paypeek/controllers/settings_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SalaryController salaryController = Get.find();
    final SettingsController settingsController = Get.find();

    // Unified app colors
    final Color gradientStart = const Color(0xFF1B1F3B); // Midnight blue
    final Color gradientEnd = const Color(0xFF0F2027); // Deep teal-black
    final Color accentColor = const Color(0xFF6C63FF); // Soft purple
    final Color cardColor = Colors.white.withOpacity(0.05);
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
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: ListView(
              children: [
                // Title
                Text(
                  'Settings',
                  style: GoogleFonts.poppins(
                    color: textColor,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),

                // Currency Settings
                Text(
                  'Currency Settings',
                  style: GoogleFonts.poppins(
                    color: textColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                Obx(() => Container(
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(12),
                        border:
                            Border.all(color: accentColor.withOpacity(0.3)),
                      ),
                      child: DropdownButtonFormField<String>(
                        dropdownColor: gradientEnd,
                        value: salaryController.currency.value,
                        style: GoogleFonts.poppins(color: textColor),
                        items: salaryController.exchangeRates.keys
                            .map((currency) {
                          return DropdownMenuItem(
                            value: currency,
                            child: Text(currency,
                                style: GoogleFonts.poppins(color: textColor)),
                          );
                        }).toList(),
                        onChanged: (newCurrency) {
                          if (newCurrency != null) {
                            salaryController.convertCurrency(newCurrency);
                          }
                        },
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.transparent,
                          labelText: 'Select Currency',
                          labelStyle: GoogleFonts.poppins(
                              color: Colors.white70, fontSize: 14),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: accentColor),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide:
                                BorderSide(color: Colors.white24, width: 1),
                          ),
                        ),
                      ),
                    )),
                const SizedBox(height: 30),

                // Preferences
                Text(
                  'Preferences',
                  style: GoogleFonts.poppins(
                    color: textColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                Obx(() => Container(
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(12),
                        border:
                            Border.all(color: accentColor.withOpacity(0.3)),
                      ),
                      child: SwitchListTile(
                        contentPadding:
                            const EdgeInsets.symmetric(horizontal: 16),
                        title: Text(
                          'Show Suggestions',
                          style: GoogleFonts.poppins(color: textColor),
                        ),
                        value: salaryController.showSuggestions.value,
                        onChanged: (value) =>
                            salaryController.toggleSuggestions(),
                        activeColor: accentColor,
                        inactiveTrackColor: Colors.white30,
                      ),
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
