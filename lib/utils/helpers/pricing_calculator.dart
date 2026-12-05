class PricingCalculator {
  PricingCalculator._();

  static const double _defaultTaxRate = 0.05;
  static const double _defaultShippingCost = 10.0;

  static const Map<String, double> _taxRates = {
    'new york': 0.08875,
    'california': 0.0725,
    'texas': 0.0625,
    'florida': 0.06,
    'washington': 0.065,
    'illinois': 0.0625,
    'pennsylvania': 0.06,
    'ohio': 0.0575,
    'ghana': 0.15,
    'nigeria': 0.075,
    'kenya': 0.16,
    'south africa': 0.15,
    'egypt': 0.14,
    'morocco': 0.20,
    'algeria': 0.19,
    'tunisia': 0.19,
    'uganda': 0.18,
    'tanzania': 0.18,
    'rwanda': 0.18,
    'ethiopia': 0.15,
    'senegal': 0.18,
    'ivory coast': 0.18,
    "cote d'ivoire": 0.18,
    'cote divoire': 0.18,
    'cameroon': 0.1925,
  };

  static const Map<String, double> _shippingCosts = {
    'new york': 8.0,
    'california': 12.0,
    'texas': 10.0,
    'florida': 11.0,
    'washington': 14.0,
    'illinois': 9.0,
    'pennsylvania': 8.0,
    'ohio': 9.0,
    'ghana': 18.0,
    'nigeria': 20.0,
    'kenya': 22.0,
    'south africa': 24.0,
    'egypt': 21.0,
    'morocco': 23.0,
    'algeria': 24.0,
    'tunisia': 22.0,
    'uganda': 24.0,
    'tanzania': 24.0,
    'rwanda': 25.0,
    'ethiopia': 26.0,
    'senegal': 27.0,
    'ivory coast': 27.0,
    "cote d'ivoire": 27.0,
    'cote divoire': 27.0,
    'cameroon': 28.0,
  };

  static double calculateTotalPrice(double price, String location) {
    final taxAmount = calculateTaxAmount(price, location);
    final shippingCost = getShippingCost(location);
    return price + taxAmount + shippingCost;
  }

  static double calculateTaxAmount(double price, String location) {
    return price * getTaxRate(location);
  }

  static double getShippingCost(String location) {
    final normalizedLocation = _normalizeLocation(location);
    return _shippingCosts[normalizedLocation] ?? _defaultShippingCost;
  }

  static double getTaxRate(String location) {
    final normalizedLocation = _normalizeLocation(location);
    return _taxRates[normalizedLocation] ?? _defaultTaxRate;
  }

  static String _normalizeLocation(String location) {
    return location.trim().toLowerCase();
  }
}
