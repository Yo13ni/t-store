// lib/constants/enums.dart

/// Text sizes for consistent typography throughout the app
enum TextSize {
  displayLarge,
  displayMedium,
  displaySmall,
  headlineLarge,
  headlineMedium,
  headlineSmall,
  titleLarge,
  titleMedium,
  titleSmall,
  bodyLarge,
  bodyMedium,
  bodySmall,
  labelLarge,
  labelMedium,
  labelSmall,
}

/// Order status for tracking order lifecycle
enum OrderStatus {
  pending,
  processing,
  shipped,
  delivered,
  cancelled,
  refunded,
  returned,
  onHold,
  failed,
  completed,
}

/// Available payment methods in the app
enum PaymentMethod {
  creditCard,
  debitCard,
  paypal,
  applePay,
  googlePay,
  cashOnDelivery,
  bankTransfer,
  wallet,
  crypto,
  upi,
  other,
}