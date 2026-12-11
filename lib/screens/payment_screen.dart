import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/app_colors.dart';
import '../core/money.dart';
import '../models/food_item.dart';
import '../models/order.dart';
import '../services/order_history.dart';
import '../widgets/payment_card_tile.dart';
import '../widgets/success_dialog.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key, required this.item, required this.portion});

  final FoodItem item;
  final int portion;

  int get orderCents => item.priceCents * portion;

  static const taxCents = 30;
  static const deliveryCents = 150;

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

enum _Method { credit, debit }

class _PaymentScreenState extends State<PaymentScreen> {
  static const _side = 19.0;

  _Method _method = _Method.credit;
  bool _saveCard = true;

  int get _totalCents =>
      widget.orderCents + PaymentScreen.taxCents + PaymentScreen.deliveryCents;

  Future<void> _pay() async {
    OrderHistory.add(
      Order(
        item: widget.item,
        portion: widget.portion,
        totalCents: _totalCents,
        paymentMethod: _method == _Method.credit ? 'Credit card' : 'Debit card',
        placedAt: DateTime.now(),
      ),
    );
    await showSuccessDialog(context);
    if (!mounted) return;
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final heading = GoogleFonts.roboto(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: AppColors.textDark,
    );

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 56,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          tooltip: 'Back',
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: AppColors.textDark,
            size: 28,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            tooltip: 'Search',
            icon: const Icon(
              Icons.search_rounded,
              color: AppColors.textDark,
              size: 30,
            ),
            onPressed: () =>
                Navigator.of(context).popUntil((route) => route.isFirst),
          ),
          const SizedBox(width: 5),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(_side, 8, _side, 16),
                children: [
                  Text('Order summary', style: heading),
                  const SizedBox(height: 16),
                  _summary(),
                  const SizedBox(height: 40),
                  Text('Payment methods', style: heading),
                  const SizedBox(height: 20),
                  PaymentCardTile(
                    logo: 'assets/img/mastercard.png',
                    title: 'Credit card',
                    maskedNumber: '5105 **** **** 0505',
                    selected: _method == _Method.credit,
                    onTap: () => setState(() => _method = _Method.credit),
                  ),
                  const SizedBox(height: 20),
                  PaymentCardTile(
                    logo: 'assets/img/visa.png',
                    title: 'Debit card',
                    maskedNumber: '3566 **** **** 0505',
                    selected: _method == _Method.debit,
                    onTap: () => setState(() => _method = _Method.debit),
                  ),
                  const SizedBox(height: 16),
                  CheckboxListTile(
                    value: _saveCard,
                    onChanged: (v) => setState(() => _saveCard = v ?? false),
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    activeColor: AppColors.primary,
                    title: Text(
                      'Save card details for future payments',
                      style: GoogleFonts.roboto(
                        fontSize: 14,
                        color: AppColors.textGrey,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            _payBar(),
          ],
        ),
      ),
    );
  }

  Widget _summary() {
    final grey = GoogleFonts.roboto(fontSize: 16, color: AppColors.textGrey);
    final bold = GoogleFonts.roboto(
      fontSize: 16,
      fontWeight: FontWeight.w700,
      color: AppColors.textDark,
    );
    final small = bold.copyWith(fontSize: 13, fontWeight: FontWeight.w600);

    Widget row(String label, String value, TextStyle style) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(child: Text(label, style: style)),
          const SizedBox(width: 12),
          Text(value, style: style),
        ],
      ),
    );

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              row('Order', formatCents(widget.orderCents), grey),
              row('Taxes', formatCents(PaymentScreen.taxCents), grey),
              row(
                'Delivery fees',
                formatCents(PaymentScreen.deliveryCents),
                grey,
              ),
              const Divider(height: 24, color: AppColors.fieldBorder),
            ],
          ),
        ),
        row('Total:', formatCents(_totalCents), bold),
        row('Estimated delivery time:', '15 - 30mins', small),
      ],
    );
  }

  Widget _payBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(_side, 8, _side, 24),
      child: Row(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total price',
                style: GoogleFonts.roboto(
                  fontSize: 14,
                  color: AppColors.textGrey,
                ),
              ),
              const SizedBox(height: 2),
              Text.rich(
                TextSpan(
                  children: [
                    const TextSpan(
                      text: '\$',
                      style: TextStyle(color: AppColors.primary),
                    ),
                    TextSpan(text: formatCents(_totalCents).substring(1)),
                  ],
                ),
                style: GoogleFonts.roboto(
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
          const Spacer(),
          SizedBox(
            width: 210,
            height: 70,
            child: ElevatedButton(
              onPressed: _pay,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.buttonDark,
                foregroundColor: Colors.white,
                elevation: 6,
                shadowColor: Colors.black38,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                textStyle: GoogleFonts.roboto(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              child: const Text('Pay Now'),
            ),
          ),
        ],
      ),
    );
  }
}
