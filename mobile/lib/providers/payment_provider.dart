import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/payment.dart';
import '../services/api/mock_payment_service.dart';
import '../constants/api_constants.dart';

// Mock mode toggle
const bool kUseMockPayments = true;

// Payments list provider
final paymentsProvider = StateNotifierProvider<PaymentsNotifier, AsyncValue<List<Payment>>>((ref) {
  return PaymentsNotifier();
});

// Saved cards provider
final savedCardsProvider = StateNotifierProvider<SavedCardsNotifier, AsyncValue<List<PaymentCard>>>((ref) {
  return SavedCardsNotifier();
});

// Payment summary provider
final paymentSummaryProvider = Provider.family<PaymentSummary, double>((ref, consultationFee) {
  return MockPaymentService.calculatePaymentSummary(consultationFee);
});

class PaymentsNotifier extends StateNotifier<AsyncValue<List<Payment>>> {
  PaymentsNotifier() : super(const AsyncValue.loading()) {
    loadPayments();
  }

  Future<void> loadPayments({String? appointmentId}) async {
    state = const AsyncValue.loading();
    
    try {
      final payments = kUseMockPayments
          ? await MockPaymentService.getPayments(appointmentId: appointmentId)
          : throw UnimplementedError('Real API not implemented yet');
      
      state = AsyncValue.data(payments);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<Payment> processPayment(CreatePaymentRequest request) async {
    print('DEBUG: PaymentsNotifier.processPayment called');
    
    try {
      // Step 1: Create payment intent
      final paymentIntent = kUseMockPayments
          ? await MockPaymentService.createPaymentIntent(request)
          : throw UnimplementedError('Real API not implemented yet');
      
      print('DEBUG: Payment intent created: ${paymentIntent.id}');
      
      // Step 2: Process the payment
      final payment = kUseMockPayments
          ? await MockPaymentService.processPayment(paymentIntent.id, request)
          : throw UnimplementedError('Real API not implemented yet');
      
      print('DEBUG: Payment processed: ${payment.id}');
      
      // Step 3: Update payments list
      state.whenData((payments) {
        state = AsyncValue.data([payment, ...payments]);
      });
      
      return payment;
    } catch (error, stackTrace) {
      print('DEBUG: Payment processing failed: $error');
      print('DEBUG: Stack trace: $stackTrace');
      rethrow;
    }
  }

  void refresh() {
    loadPayments();
  }
}

class SavedCardsNotifier extends StateNotifier<AsyncValue<List<PaymentCard>>> {
  SavedCardsNotifier() : super(const AsyncValue.loading()) {
    loadCards();
  }

  Future<void> loadCards() async {
    state = const AsyncValue.loading();
    
    try {
      final cards = kUseMockPayments
          ? await MockPaymentService.getSavedCards()
          : throw UnimplementedError('Real API not implemented yet');
      
      state = AsyncValue.data(cards);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<PaymentCard> addCard({
    required String cardNumber,
    required int expMonth,
    required int expYear,
    required String cvc,
    String? holderName,
    bool setAsDefault = false,
  }) async {
    try {
      final newCard = kUseMockPayments
          ? await MockPaymentService.addCard(
              cardNumber: cardNumber,
              expMonth: expMonth,
              expYear: expYear,
              cvc: cvc,
              holderName: holderName,
              setAsDefault: setAsDefault,
            )
          : throw UnimplementedError('Real API not implemented yet');
      
      // Update cards list
      state.whenData((cards) {
        state = AsyncValue.data([...cards, newCard]);
      });
      
      return newCard;
    } catch (error) {
      rethrow;
    }
  }

  Future<void> deleteCard(String cardId) async {
    try {
      if (kUseMockPayments) {
        await MockPaymentService.deleteCard(cardId);
      } else {
        throw UnimplementedError('Real API not implemented yet');
      }
      
      // Update cards list
      state.whenData((cards) {
        final updatedCards = cards.where((card) => card.id != cardId).toList();
        state = AsyncValue.data(updatedCards);
      });
    } catch (error) {
      rethrow;
    }
  }

  Future<PaymentCard> setDefaultCard(String cardId) async {
    try {
      final updatedCard = kUseMockPayments
          ? await MockPaymentService.setDefaultCard(cardId)
          : throw UnimplementedError('Real API not implemented yet');
      
      // Update cards list
      state.whenData((cards) {
        final updatedCards = cards.map((card) {
          if (card.id == cardId) {
            return updatedCard;
          } else {
            return card.copyWith(isDefault: false);
          }
        }).toList();
        state = AsyncValue.data(updatedCards);
      });
      
      return updatedCard;
    } catch (error) {
      rethrow;
    }
  }

  void refresh() {
    loadCards();
  }
}

// Helper providers
final defaultCardProvider = Provider<PaymentCard?>((ref) {
  final cardsAsync = ref.watch(savedCardsProvider);
  return cardsAsync.whenOrNull(
    data: (cards) => cards.firstWhere(
      (card) => card.isDefault,
      orElse: () => cards.first,
    ),
  );
});

final hasPaymentMethodProvider = Provider<bool>((ref) {
  final cardsAsync = ref.watch(savedCardsProvider);
  return cardsAsync.whenOrNull(
    data: (cards) => cards.isNotEmpty,
  ) ?? false;
});
