import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../models/payment.dart';
import '../../models/appointment.dart';
import '../../providers/payment_provider.dart';
import '../../providers/appointment_provider.dart';

class PaymentScreen extends ConsumerStatefulWidget {
  final String appointmentId;
  final double amount;

  const PaymentScreen({
    super.key,
    required this.appointmentId,
    required this.amount,
  });

  @override
  ConsumerState<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends ConsumerState<PaymentScreen> {
  PaymentMethod _selectedMethod = PaymentMethod.creditCard;
  PaymentCard? _selectedCard;
  bool _isProcessing = false;
  bool _saveCard = false;

  @override
  Widget build(BuildContext context) {
    final paymentSummary = ref.watch(paymentSummaryProvider(widget.amount));
    final savedCardsAsync = ref.watch(savedCardsProvider);
    final defaultCard = ref.watch(defaultCardProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Payment Summary Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Payment Summary',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _SummaryRow('Consultation Fee', '\$${paymentSummary.subtotal.toStringAsFixed(2)}'),
                        _SummaryRow('Tax (8%)', '\$${paymentSummary.tax.toStringAsFixed(2)}'),
                        if (paymentSummary.discount > 0)
                          _SummaryRow('Discount', '-\$${paymentSummary.discount.toStringAsFixed(2)}', 
                              color: Colors.green),
                        const Divider(),
                        _SummaryRow(
                          'Total',
                          '\$${paymentSummary.total.toStringAsFixed(2)}',
                          isTotal: true,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Payment Method Selection
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Payment Method',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        
                        // Payment method options
                        _PaymentMethodTile(
                          method: PaymentMethod.creditCard,
                          title: 'Credit/Debit Card',
                          icon: Icons.credit_card,
                          isSelected: _selectedMethod == PaymentMethod.creditCard,
                          onTap: () => setState(() => _selectedMethod = PaymentMethod.creditCard),
                        ),
                        _PaymentMethodTile(
                          method: PaymentMethod.applePay,
                          title: 'Apple Pay',
                          icon: Icons.apple,
                          isSelected: _selectedMethod == PaymentMethod.applePay,
                          onTap: () => setState(() => _selectedMethod = PaymentMethod.applePay),
                        ),
                        _PaymentMethodTile(
                          method: PaymentMethod.googlePay,
                          title: 'Google Pay',
                          icon: Icons.g_mobiledata,
                          isSelected: _selectedMethod == PaymentMethod.googlePay,
                          onTap: () => setState(() => _selectedMethod = PaymentMethod.googlePay),
                        ),
                        _PaymentMethodTile(
                          method: PaymentMethod.paypal,
                          title: 'PayPal',
                          icon: Icons.payment,
                          isSelected: _selectedMethod == PaymentMethod.paypal,
                          onTap: () => setState(() => _selectedMethod = PaymentMethod.paypal),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Saved Cards (if credit card is selected)
                if (_selectedMethod == PaymentMethod.creditCard)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Saved Cards',
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              TextButton(
                                onPressed: () => _showAddCardDialog(),
                                child: const Text('Add New'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          
                          savedCardsAsync.when(
                            loading: () => const Center(child: CircularProgressIndicator()),
                            error: (error, stack) => Text('Error loading cards: $error'),
                            data: (cards) {
                              if (cards.isEmpty) {
                                return Column(
                                  children: [
                                    const Text('No saved cards'),
                                    const SizedBox(height: 8),
                                    ElevatedButton(
                                      onPressed: () => _showAddCardDialog(),
                                      child: const Text('Add Card'),
                                    ),
                                  ],
                                );
                              }
                              
                              // Set default selected card
                              if (_selectedCard == null && defaultCard != null) {
                                _selectedCard = defaultCard;
                              }
                              
                              return Column(
                                children: cards.map((card) {
                                  return _CardTile(
                                    card: card,
                                    isSelected: _selectedCard?.id == card.id,
                                    onTap: () => setState(() => _selectedCard = card),
                                  );
                                }).toList(),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),

                const SizedBox(height: 16),

                // Security Notice
                Card(
                  color: Colors.blue.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Icon(Icons.security, color: Colors.blue.shade700),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Secure Payment',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue.shade700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Your payment information is encrypted and secure.',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.blue.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Pay Button
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 1,
                  blurRadius: 5,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _canProcessPayment() ? _processPayment : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  foregroundColor: Colors.white,
                ),
                child: _isProcessing
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : Text(
                        'Pay \$${paymentSummary.total.toStringAsFixed(2)}',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool _canProcessPayment() {
    if (_isProcessing) return false;
    
    if (_selectedMethod == PaymentMethod.creditCard) {
      return _selectedCard != null;
    }
    
    return true; // Other payment methods don't need card selection
  }

  Future<void> _processPayment() async {
    if (!_canProcessPayment()) return;
    
    setState(() {
      _isProcessing = true;
    });
    
    try {
      final paymentSummary = ref.read(paymentSummaryProvider(widget.amount));
      
      final request = CreatePaymentRequest(
        appointmentId: widget.appointmentId,
        amount: paymentSummary.total,
        method: _selectedMethod,
        paymentMethodData: _selectedMethod == PaymentMethod.creditCard && _selectedCard != null
            ? {'cardId': _selectedCard!.id}
            : null,
      );
      
      final payment = await ref.read(paymentsProvider.notifier).processPayment(request);
      
      if (mounted) {
        // Update appointment status to confirmed after successful payment
        await ref.read(appointmentsProvider.notifier).updateAppointment(
          widget.appointmentId,
          const UpdateAppointmentRequest(status: AppointmentStatus.confirmed),
        );
        
        // Show success dialog
        _showPaymentSuccessDialog(payment);
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Payment failed: $error'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
      }
    }
  }

  void _showPaymentSuccessDialog(Payment payment) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        icon: const Icon(
          Icons.check_circle,
          color: Colors.green,
          size: 64,
        ),
        title: const Text('Payment Successful!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Payment ID: ${payment.id}'),
            const SizedBox(height: 8),
            Text('Amount: \$${payment.amount.toStringAsFixed(2)}'),
            const SizedBox(height: 8),
            Text('Method: ${payment.methodDisplayName}'),
            if (payment.receiptUrl != null) ...[
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  // TODO: Open receipt URL
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Receipt feature coming soon!')),
                  );
                },
                child: const Text('View Receipt'),
              ),
            ],
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close dialog
              context.pop(); // Go back to previous screen
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  void _showAddCardDialog() {
    // TODO: Implement add card dialog
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add card feature coming soon!')),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? color;
  final bool isTotal;

  const _SummaryRow(
    this.label,
    this.value, {
    this.color,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: isTotal ? FontWeight.bold : null,
              color: color,
            ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _PaymentMethodTile extends StatelessWidget {
  final PaymentMethod method;
  final String title;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _PaymentMethodTile({
    required this.method,
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? const Color(0xFF2E7D32) : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
          color: isSelected ? const Color(0xFF2E7D32).withOpacity(0.05) : null,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? const Color(0xFF2E7D32) : Colors.grey.shade600,
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.w500 : null,
                color: isSelected ? const Color(0xFF2E7D32) : null,
              ),
            ),
            const Spacer(),
            if (isSelected)
              const Icon(
                Icons.check_circle,
                color: Color(0xFF2E7D32),
              ),
          ],
        ),
      ),
    );
  }
}

class _CardTile extends StatelessWidget {
  final PaymentCard card;
  final bool isSelected;
  final VoidCallback onTap;

  const _CardTile({
    required this.card,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? const Color(0xFF2E7D32) : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
          color: isSelected ? const Color(0xFF2E7D32).withOpacity(0.05) : null,
        ),
        child: Row(
          children: [
            Icon(
              Icons.credit_card,
              color: isSelected ? const Color(0xFF2E7D32) : Colors.grey.shade600,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${card.brandDisplayName} ${card.displayName}',
                    style: TextStyle(
                      fontWeight: isSelected ? FontWeight.w500 : null,
                      color: isSelected ? const Color(0xFF2E7D32) : null,
                    ),
                  ),
                  Text(
                    'Expires ${card.expiryDate}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            if (card.isDefault)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Default',
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.blue.shade700,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            const SizedBox(width: 8),
            if (isSelected)
              const Icon(
                Icons.check_circle,
                color: Color(0xFF2E7D32),
              ),
          ],
        ),
      ),
    );
  }
}
