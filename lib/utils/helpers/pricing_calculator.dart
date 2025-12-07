class TpricingCalculator {
  static double calculateTotalPrice(double price, String location) {
    double taxAmount = calculateTax(price, location);
    double shippingCost = calculateShippingCost(price, location);
    return price + taxAmount + shippingCost;
  }

  static double calculateShippingCost(double price, String location) {
    double shippingCost = getShippingCost(location);
    // free shipping for orders over $100
    if (price >= 100) {
      return 0;
    }
    return shippingCost;
  }

  static double calculateTax(double price, String location) {
    double taxRate = getTaxRateForLocation(location);
    return price * taxRate;
  }

  static double getTaxRateForLocation(String location) {
    // This is a placeholder. In a real app, you would fetch this from a database or API.
    switch (location.toLowerCase()) {
      case 'usa':
        return 0.10;
      case 'uk':
        return 0.20;
      case 'canada':
        return 0.13;
      default:
        return 0.0;
    }
  }

  static double getShippingCost(String location) {
    // This is a placeholder. In a real app, you would fetch this from a database or API.
    switch (location.toLowerCase()) {
      case 'usa':
        return 5.0;
      case 'uk':
        return 7.0;
      case 'canada':
        return 6.0;
      default:
        return 10.0;
    }
  }
}
