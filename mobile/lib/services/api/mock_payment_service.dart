import '../../../models/payment.dart';

class MockPaymentService {
  static final List<Payment> _payments = [
    Payment(
      id: '1',
      appointmentId: '1',
      userId: 'demo-user',
      amount: 75.0,
      status: PaymentStatus.completed,
      method: PaymentMethod.creditCard,
      transactionId: 'txn_1234567890',
      stripePaymentIntentId: 'pi_1234567890',
      receiptUrl: 'https://receipt.example.com/1',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      updatedAt: DateTime.now().subtract(const Duration(days: 2)),
      paidAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Payment(
      id: '2',
      appointmentId: '3',
      userId: 'demo-user',
      amount: 85.0,
      status: PaymentStatus.completed,
      method: PaymentMethod.applePay,
      transactionId: 'txn_0987654321',
      receiptUrl: 'https://receipt.example.com/2',
      createdAt: DateTime.now().subtract(const Duration(days: 14)),
      updatedAt: DateTime.now().subtract(const Duration(days: 14)),
      paidAt: DateTime.now().subtract(const Duration(days: 14)),
    ),
  ];

  static final List<PaymentCard> _savedCards = [
    PaymentCard(
      id: 'card_1',
      last4: '4242',
      brand: 'visa',
      expMonth: 12,
      expYear: 2027,
      holderName: 'John Doe',
      isDefault: true,
    ),
    PaymentCard(
      id: 'card_2',
      last4: '0005',
      brand: 'mastercard',
      expMonth: 8,
      expYear: 2026,
      holderName: 'John Doe',
      isDefault: false,
    ),
  ];

  static Future<List<Payment>> getPayments({String? appointmentId}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    var filtered = List<Payment>.from(_payments);
    
    if (appointmentId != null) {
      filtered = filtered.where((payment) => payment.appointmentId == appointmentId).toList();
    }
    
    // Sort by creation date (newest first)
    filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    
    return filtered;
  }

  static Future<Payment> getPayment(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final payment = _payments.firstWhere(
      (payment) => payment.id == id,
      orElse: () => throw Exception('Payment not found'),
    );
    
    return payment;
  }

  static Future<PaymentIntent> createPaymentIntent(CreatePaymentRequest request) async {
    print('DEBUG: MockPaymentService.createPaymentIntent called');
    print('DEBUG: Request details:');
    print('  - appointmentId: ${request.appointmentId}');
    print('  - amount: \$${request.amount.toStringAsFixed(2)}');
    print('  - method: ${request.method}');
    
    await Future.delayed(const Duration(milliseconds: 800));
    
    final paymentIntent = PaymentIntent(
      id: 'pi_${DateTime.now().millisecondsSinceEpoch}',
      clientSecret: 'pi_${DateTime.now().millisecondsSinceEpoch}_secret_${DateTime.now().microsecondsSinceEpoch}',
      amount: request.amount,
      currency: 'USD',
      status: PaymentStatus.pending,
    );
    
    print('DEBUG: Created payment intent: ${paymentIntent.id}');
    return paymentIntent;
  }

  static Future<Payment> processPayment(
    String paymentIntentId,
    CreatePaymentRequest request,
  ) async {
    print('DEBUG: MockPaymentService.processPayment called');
    print('DEBUG: Processing payment intent: $paymentIntentId');
    
    await Future.delayed(const Duration(milliseconds: 1200));
    
    // Simulate payment processing with 90% success rate
    final isSuccess = DateTime.now().millisecond % 10 != 0;
    
    final payment = Payment(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      appointmentId: request.appointmentId,
      userId: 'demo-user',
      amount: request.amount,
      status: isSuccess ? PaymentStatus.completed : PaymentStatus.failed,
      method: request.method,
      transactionId: isSuccess ? 'txn_${DateTime.now().millisecondsSinceEpoch}' : null,
      stripePaymentIntentId: paymentIntentId,
      receiptUrl: isSuccess ? 'https://receipt.example.com/${DateTime.now().millisecondsSinceEpoch}' : null,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      paidAt: isSuccess ? DateTime.now() : null,
    );
    
    if (isSuccess) {
      _payments.add(payment);
      print('DEBUG: Payment processed successfully: ${payment.id}');
    } else {
      print('DEBUG: Payment failed');
      throw Exception('Payment processing failed. Please try again.');
    }
    
    return payment;
  }

  static Future<List<PaymentCard>> getSavedCards() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List<PaymentCard>.from(_savedCards);
  }

  static Future<PaymentCard> addCard({
    required String cardNumber,
    required int expMonth,
    required int expYear,
    required String cvc,
    String? holderName,
    bool setAsDefault = false,
  }) async {
    await Future.delayed(const Duration(milliseconds: 600));
    
    // Extract last 4 digits and determine brand
    final last4 = cardNumber.substring(cardNumber.length - 4);
    String brand = 'unknown';
    
    if (cardNumber.startsWith('4')) {
      brand = 'visa';
    } else if (cardNumber.startsWith('5') || cardNumber.startsWith('2')) {
      brand = 'mastercard';
    } else if (cardNumber.startsWith('3')) {
      brand = 'amex';
    }
    
    final newCard = PaymentCard(
      id: 'card_${DateTime.now().millisecondsSinceEpoch}',
      last4: last4,
      brand: brand,
      expMonth: expMonth,
      expYear: expYear,
      holderName: holderName,
      isDefault: setAsDefault,
    );
    
    // If setting as default, update other cards
    if (setAsDefault) {
      for (int i = 0; i < _savedCards.length; i++) {
        _savedCards[i] = _savedCards[i].copyWith(isDefault: false);
      }
    }
    
    _savedCards.add(newCard);
    return newCard;
  }

  static Future<void> deleteCard(String cardId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    _savedCards.removeWhere((card) => card.id == cardId);
  }

  static Future<PaymentCard> setDefaultCard(String cardId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    // Update all cards to not be default
    for (int i = 0; i < _savedCards.length; i++) {
      _savedCards[i] = _savedCards[i].copyWith(isDefault: false);
    }
    
    // Set the selected card as default
    final cardIndex = _savedCards.indexWhere((card) => card.id == cardId);
    if (cardIndex == -1) {
      throw Exception('Card not found');
    }
    
    _savedCards[cardIndex] = _savedCards[cardIndex].copyWith(isDefault: true);
    return _savedCards[cardIndex];
  }

  static PaymentSummary calculatePaymentSummary(double consultationFee) {
    final subtotal = consultationFee;
    final tax = subtotal * 0.08; // 8% tax
    final discount = 0.0; // No discount for now
    final total = subtotal + tax - discount;
    
    return PaymentSummary(
      subtotal: subtotal,
      tax: tax,
      discount: discount,
      total: total,
    );
  }

  static Future<String> generateReceiptUrl(String paymentId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return 'https://receipt.petpal.com/payment/$paymentId';
  }
}

// Extension to add copyWith method to PaymentCard
extension PaymentCardCopyWith on PaymentCard {
  PaymentCard copyWith({
    String? id,
    String? last4,
    String? brand,
    int? expMonth,
    int? expYear,
    String? holderName,
    bool? isDefault,
  }) {
    return PaymentCard(
      id: id ?? this.id,
      last4: last4 ?? this.last4,
      brand: brand ?? this.brand,
      expMonth: expMonth ?? this.expMonth,
      expYear: expYear ?? this.expYear,
      holderName: holderName ?? this.holderName,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}
