import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SalaryController extends GetxController {
  RxDouble salary = 0.0.obs;
  RxString currency = 'USD'.obs;
  RxDouble taxPercentage = 10.0.obs;
  RxDouble savingsPercentage = 20.0.obs;
  RxDouble expensesPercentage = 70.0.obs;

  RxBool showSuggestions = true.obs;

  final Map<String, double> exchangeRates = {
    'USD': 1.0,
    'PKR': 278.50,
    'EUR': 0.92,
    'GBP': 0.79,
    'JPY': 151.63,
    'CAD': 1.37,
    'AUD': 1.52,
  };

  @override
  void onInit() {
    super.onInit();
    loadSavedData();
  }

  Future<void> loadSavedData() async {
    final prefs = await SharedPreferences.getInstance();
    salary.value = prefs.getDouble('lastSalary') ?? 0.0;
    currency.value = prefs.getString('currency') ?? 'USD';
    taxPercentage.value = prefs.getDouble('taxPercentage') ?? 10.0;
    savingsPercentage.value = prefs.getDouble('savingsPercentage') ?? 20.0;
    expensesPercentage.value = prefs.getDouble('expensesPercentage') ?? 70.0;
    showSuggestions.value = prefs.getBool('showSuggestions') ?? true;
  }

  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('lastSalary', salary.value);
    await prefs.setString('currency', currency.value);
    await prefs.setDouble('taxPercentage', taxPercentage.value);
    await prefs.setDouble('savingsPercentage', savingsPercentage.value);
    await prefs.setDouble('expensesPercentage', expensesPercentage.value);
    await prefs.setBool('showSuggestions', showSuggestions.value);
  }

  double get taxAmount => salary.value * (taxPercentage.value / 100);
  double get savingsAmount => salary.value * (savingsPercentage.value / 100);
  double get expensesAmount => salary.value * (expensesPercentage.value / 100);
  double get netIncome => salary.value - taxAmount;

  void convertCurrency(String newCurrency) {
    if (currency.value == newCurrency) return;

    final currentRate = exchangeRates[currency.value] ?? 1.0;
    final newRate = exchangeRates[newCurrency] ?? 1.0;

    salary.value = (salary.value / currentRate) * newRate;
    currency.value = newCurrency;
    saveData();
  }

  void updatePercentages(double tax, double savings) {
    taxPercentage.value = tax;
    savingsPercentage.value = savings;
    expensesPercentage.value = 100 - tax - savings;
    saveData();
  }

  void toggleSuggestions() {
    showSuggestions.toggle();
    saveData();
  }
}