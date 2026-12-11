import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/app_colors.dart';
import '../core/money.dart';
import '../models/food_item.dart';
import '../widgets/portion_stepper.dart';
import '../widgets/spicy_slider.dart';
import 'payment_screen.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key, required this.item});

  final FoodItem item;

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  static const _sidePadding = 19.0;

  double _spicy = 0.6;
  int _portion = 1;

  int get _totalCents => widget.item.priceCents * _portion;

  String get _totalPrice => formatCents(_totalCents);

  @override
  Widget build(BuildContext context) {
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
            onPressed: () => Navigator.of(context).pop(),
          ),
          const SizedBox(width: 5),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(child: _buildDetails()),
            _buildOptions(),
            _buildOrderBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildDetails() {
    final item = widget.item;
    final grey = GoogleFonts.roboto(fontSize: 15, color: AppColors.textGrey);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _BurgerImage(tag: 'food-${item.id}', image: item.image),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: _sidePadding),
            child: _buildInfo(item, grey),
          ),
        ],
      ),
    );
  }

  Widget _buildInfo(FoodItem item, TextStyle grey) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.fullName,
          style: GoogleFonts.roboto(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.star_rounded, color: AppColors.star, size: 20),
            const SizedBox(width: 4),
            Text(item.rating.toStringAsFixed(1), style: grey),
            Text('  —  ', style: grey.copyWith(color: AppColors.fieldBorder)),
            Text('${item.deliveryMinutes} mins', style: grey),
          ],
        ),
        const SizedBox(height: 16),
        Text(item.description, style: grey.copyWith(fontSize: 16, height: 1.7)),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildOptions() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(_sidePadding, 8, _sidePadding, 48),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SpicySlider(
            value: _spicy,
            onChanged: (v) => setState(() => _spicy = v),
          ),
          PortionStepper(
            value: _portion,
            onChanged: (v) => setState(() => _portion = v),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(_sidePadding, 0, _sidePadding, 30),
      child: Row(
        children: [
          Container(
            height: 70,
            constraints: const BoxConstraints(minWidth: 104),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.35),
                  offset: const Offset(0, 6),
                  blurRadius: 14,
                ),
              ],
            ),
            child: Text(
              _totalPrice,
              style: GoogleFonts.roboto(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 49),
          Expanded(
            child: SizedBox(
              height: 70,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) =>
                        PaymentScreen(item: widget.item, portion: _portion),
                  ),
                ),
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
                child: const Text('ORDER NOW'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BurgerImage extends StatelessWidget {
  const _BurgerImage({required this.tag, required this.image});

  final String tag;
  final String image;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Container(
      height: width * 0.8,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 19),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            bottom: 10,
            child: Container(
              width: width * 0.6,
              height: 20,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.elliptical(130, 12)),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x33000000),
                    blurRadius: 24,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
          ),
          Positioned.fill(
            child: Hero(
              tag: tag,
              child: Image.asset(
                image,
                fit: BoxFit.contain,
                alignment: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
