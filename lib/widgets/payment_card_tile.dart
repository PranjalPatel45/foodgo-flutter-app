import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/app_colors.dart';

class PaymentCardTile extends StatelessWidget {
  const PaymentCardTile({
    super.key,
    required this.logo,
    required this.title,
    required this.maskedNumber,
    required this.selected,
    required this.onTap,
  });

  final String logo;
  final String title;
  final String maskedNumber;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = selected ? Colors.white : AppColors.textDark;
    final sub = selected ? Colors.white70 : AppColors.textGrey;

    return Semantics(
      selected: selected,
      button: true,
      label: '$title $maskedNumber',
      child: Material(
        color: selected ? AppColors.buttonDark : AppColors.chipGrey,
        borderRadius: BorderRadius.circular(20),
        elevation: selected ? 6 : 2,
        shadowColor: Colors.black26,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: SizedBox(
            height: 80,
            child: Row(
              children: [
                const SizedBox(width: 16),
                SizedBox(
                  width: 70,
                  height: 44,
                  child: Image.asset(logo, fit: BoxFit.contain),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.roboto(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: fg,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        maskedNumber,
                        style: GoogleFonts.roboto(fontSize: 13, color: sub),
                      ),
                    ],
                  ),
                ),
                _RadioDot(selected: selected),
                const SizedBox(width: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RadioDot extends StatelessWidget {
  const _RadioDot({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: selected ? Colors.white : AppColors.fieldBorder,
          width: 2,
        ),
      ),
      alignment: Alignment.center,
      child: selected
          ? Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            )
          : null,
    );
  }
}
