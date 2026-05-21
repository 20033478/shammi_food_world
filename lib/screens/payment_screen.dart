import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../theme/app_theme.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _selectedMethod = 'Cash on Delivery';

  final List<String> _paymentMethods = [
    'Credit / Debit Card',
    'Apple Pay',
    'Google Pay',
    'Cash on Delivery',
  ];

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order summary card
            Container(
              padding: const EdgeInsets.all(16),
              color: AppTheme.surface,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Order Summary',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...cart.items.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              '${item.foodItem.name} x${item.quantity}',
                              style: GoogleFonts.poppins(fontSize: 13, color: AppTheme.textSecondary),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            '\$${item.totalPrice.toStringAsFixed(2)}',
                            style: GoogleFonts.poppins(fontSize: 13, color: AppTheme.textPrimary),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Divider(height: 20),
                  _SummaryLine(label: 'Subtotal', value: '\$${cart.subtotal.toStringAsFixed(2)}'),
                  const SizedBox(height: 4),
                  _SummaryLine(label: 'Delivery', value: '\$3.99'),
                  const SizedBox(height: 8),
                  _SummaryLine(
                    label: 'Total',
                    value: '\$${cart.total.toStringAsFixed(2)}',
                    bold: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Payment Method',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w700,
                fontSize: 15,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              color: AppTheme.surface,
              child: RadioGroup<String>(
                groupValue: _selectedMethod,
                onChanged: (v) => setState(() => _selectedMethod = v!),
                child: Column(
                  children: _paymentMethods.map((method) {
                    return RadioListTile<String>(
                      value: method,
                      activeColor: AppTheme.primary,
                      title: Text(method, style: GoogleFonts.poppins(fontSize: 14)),
                    );
                  }).toList(),
                ),
              ),
            ),
            // Card input fields shown only for credit/debit card
            if (_selectedMethod == 'Credit / Debit Card') ...[
              const SizedBox(height: 20),
              Text(
                'Card Details',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w700, fontSize: 15),
              ),
              const SizedBox(height: 12),
              TextFormField(
                keyboardType: TextInputType.number,
                style: GoogleFonts.poppins(),
                decoration: InputDecoration(
                  hintText: 'Card Number',
                  hintStyle: GoogleFonts.poppins(color: AppTheme.textSecondary),
                  prefixIcon: const Icon(Icons.credit_card, color: AppTheme.textSecondary, size: 20),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      style: GoogleFonts.poppins(),
                      decoration: InputDecoration(
                        hintText: 'MM / YY',
                        hintStyle: GoogleFonts.poppins(color: AppTheme.textSecondary),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      obscureText: true,
                      style: GoogleFonts.poppins(),
                      decoration: InputDecoration(
                        hintText: 'CVV',
                        hintStyle: GoogleFonts.poppins(color: AppTheme.textSecondary),
                      ),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _placeOrder(context, cart),
                child: const Text('Place Order'),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _placeOrder(BuildContext context, CartProvider cart) {
    cart.clearCart();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: const RoundedRectangleBorder(),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              width: 70,
              height: 70,
              decoration: const BoxDecoration(
                color: AppTheme.success,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check, color: Colors.white, size: 38),
            ),
            const SizedBox(height: 20),
            Text(
              'Order Placed!',
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Your food is on its way 🎉',
              style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.textSecondary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/home',
                  (route) => false,
                ),
                child: const Text('Back to Home'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryLine extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;

  const _SummaryLine({required this.label, required this.value, this.bold = false});

  @override
  Widget build(BuildContext context) {
    final style = GoogleFonts.poppins(
      fontSize: bold ? 15 : 13,
      fontWeight: bold ? FontWeight.w700 : FontWeight.normal,
      color: bold ? AppTheme.textPrimary : AppTheme.textSecondary,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(value, style: style.copyWith(color: bold ? AppTheme.primary : null)),
      ],
    );
  }
}
