import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_theme.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.image,
  });

  final String title;
  final String subtitle;
  final Widget? image;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final grey = textTheme.bodyMedium?.copyWith(color: AppColors.textGrey);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Foodgo',
          textAlign: TextAlign.center,
          style: AppTheme.logo(color: AppColors.primary),
        ),
        const SizedBox(height: 4),
        Text(
          'Order your favourite food!',
          textAlign: TextAlign.center,
          style: grey,
        ),
        if (image != null) ...[const SizedBox(height: 16), image!],
        const SizedBox(height: 24),
        Text(
          title,
          style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        Text(subtitle, style: grey),
        const SizedBox(height: 24),
      ],
    );
  }
}
