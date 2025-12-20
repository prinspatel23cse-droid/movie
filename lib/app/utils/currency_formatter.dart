class CurrencyFormatter {
  static String format(double amount) {
    return '₹${amount.toStringAsFixed(0)}';
  }
  
  static String formatWithDecimals(double amount) {
    return '₹${amount.toStringAsFixed(2)}';
  }
}
