import 'package:json_annotation/json_annotation.dart';

part 'payment.g.dart';

@JsonSerializable()
class Payment {
  final String id;
  final String appointmentId;
  final String userId;
  final double amount;
  final PaymentStatus status;
  final PaymentMethod method;
  final String? transactionId;
  final String? stripePaymentIntentId;
  final String? receiptUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? paidAt;

  const Payment({
    required this.id,
    required this.appointmentId,
    required this.userId,
    required this.amount,
    required this.status,
    required this.method,
    this.transactionId,
    this.stripePaymentIntentId,
    this.receiptUrl,
    required this.createdAt,
    required this.updatedAt,
    this.paidAt,
  });

  factory Payment.fromJson(Map<String, dynamic> json) => _$PaymentFromJson(json);
  Map<String, dynamic> toJson() => _$PaymentToJson(this);

  Payment copyWith({
    String? id,
    String? appointmentId,
    String? userId,
    double? amount,
    PaymentStatus? status,
    PaymentMethod? method,
    String? transactionId,
    String? stripePaymentIntentId,
    String? receiptUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? paidAt,
  }) {
    return Payment(
      id: id ?? this.id,
      appointmentId: appointmentId ?? this.appointmentId,
      userId: userId ?? this.userId,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      method: method ?? this.method,
      transactionId: transactionId ?? this.transactionId,
      stripePaymentIntentId: stripePaymentIntentId ?? this.stripePaymentIntentId,
      receiptUrl: receiptUrl ?? this.receiptUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      paidAt: paidAt ?? this.paidAt,
    );
  }

  String get statusDisplayName {
    switch (status) {
      case PaymentStatus.pending:
        return 'Pending';
      case PaymentStatus.processing:
        return 'Processing';
      case PaymentStatus.completed:
        return 'Completed';
      case PaymentStatus.failed:
        return 'Failed';
      case PaymentStatus.cancelled:
        return 'Cancelled';
      case PaymentStatus.refunded:
        return 'Refunded';
    }
  }

  String get methodDisplayName {
    switch (method) {
      case PaymentMethod.creditCard:
        return 'Credit Card';
      case PaymentMethod.debitCard:
        return 'Debit Card';
      case PaymentMethod.paypal:
        return 'PayPal';
      case PaymentMethod.applePay:
        return 'Apple Pay';
      case PaymentMethod.googlePay:
        return 'Google Pay';
      case PaymentMethod.bankTransfer:
        return 'Bank Transfer';
    }
  }

  bool get isPaid => status == PaymentStatus.completed;
  bool get isPending => status == PaymentStatus.pending || status == PaymentStatus.processing;
  bool get isFailed => status == PaymentStatus.failed || status == PaymentStatus.cancelled;
}

@JsonEnum()
enum PaymentStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('processing')
  processing,
  @JsonValue('completed')
  completed,
  @JsonValue('failed')
  failed,
  @JsonValue('cancelled')
  cancelled,
  @JsonValue('refunded')
  refunded,
}

@JsonEnum()
enum PaymentMethod {
  @JsonValue('credit_card')
  creditCard,
  @JsonValue('debit_card')
  debitCard,
  @JsonValue('paypal')
  paypal,
  @JsonValue('apple_pay')
  applePay,
  @JsonValue('google_pay')
  googlePay,
  @JsonValue('bank_transfer')
  bankTransfer,
}

@JsonSerializable()
class CreatePaymentRequest {
  final String appointmentId;
  final double amount;
  final PaymentMethod method;
  final Map<String, dynamic>? paymentMethodData;

  const CreatePaymentRequest({
    required this.appointmentId,
    required this.amount,
    required this.method,
    this.paymentMethodData,
  });

  factory CreatePaymentRequest.fromJson(Map<String, dynamic> json) => 
      _$CreatePaymentRequestFromJson(json);
  Map<String, dynamic> toJson() => _$CreatePaymentRequestToJson(this);
}

@JsonSerializable()
class PaymentIntent {
  final String id;
  final String clientSecret;
  final double amount;
  final String currency;
  final PaymentStatus status;

  const PaymentIntent({
    required this.id,
    required this.clientSecret,
    required this.amount,
    required this.currency,
    required this.status,
  });

  factory PaymentIntent.fromJson(Map<String, dynamic> json) => 
      _$PaymentIntentFromJson(json);
  Map<String, dynamic> toJson() => _$PaymentIntentToJson(this);
}

@JsonSerializable()
class PaymentCard {
  final String id;
  final String last4;
  final String brand;
  final int expMonth;
  final int expYear;
  final String? holderName;
  final bool isDefault;

  const PaymentCard({
    required this.id,
    required this.last4,
    required this.brand,
    required this.expMonth,
    required this.expYear,
    this.holderName,
    this.isDefault = false,
  });

  factory PaymentCard.fromJson(Map<String, dynamic> json) => 
      _$PaymentCardFromJson(json);
  Map<String, dynamic> toJson() => _$PaymentCardToJson(this);

  String get displayName => '•••• •••• •••• $last4';
  String get expiryDate => '${expMonth.toString().padLeft(2, '0')}/${expYear.toString().substring(2)}';
  String get brandDisplayName => brand.toUpperCase();
}

@JsonSerializable()
class PaymentSummary {
  final double subtotal;
  final double tax;
  final double discount;
  final double total;
  final String currency;

  const PaymentSummary({
    required this.subtotal,
    required this.tax,
    required this.discount,
    required this.total,
    this.currency = 'USD',
  });

  factory PaymentSummary.fromJson(Map<String, dynamic> json) => 
      _$PaymentSummaryFromJson(json);
  Map<String, dynamic> toJson() => _$PaymentSummaryToJson(this);
}
