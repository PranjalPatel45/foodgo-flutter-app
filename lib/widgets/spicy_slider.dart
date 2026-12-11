import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/app_colors.dart';

class SpicySlider extends StatelessWidget {
  const SpicySlider({super.key, required this.value, required this.onChanged});

  static const width = 171.0;

  final double value;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final label = GoogleFonts.roboto(fontSize: 13, fontWeight: FontWeight.w500);

    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Spicy',
            style: GoogleFonts.roboto(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: AppColors.textDark,
            ),
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 4,
              activeTrackColor: AppColors.primary,
              inactiveTrackColor: AppColors.chipGrey,
              thumbColor: AppColors.primary,
              overlayColor: AppColors.primary.withValues(alpha: 0.12),
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
              trackShape: const RoundedRectSliderTrackShape(),
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            child: Slider(
              value: value,
              onChanged: onChanged,
              semanticFormatterCallback: (v) =>
                  v < 0.34 ? 'Mild' : (v < 0.67 ? 'Medium' : 'Hot'),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Mild', style: label.copyWith(color: AppColors.mild)),
              Text('Hot', style: label.copyWith(color: AppColors.primary)),
            ],
          ),
        ],
      ),
    );
  }
}
