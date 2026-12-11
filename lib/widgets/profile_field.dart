import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/app_colors.dart';

class ProfileField extends StatelessWidget {
  const ProfileField({
    super.key,
    required this.label,
    required this.controller,
    this.editable = false,
    this.obscure = false,
    this.labelIcon,
    this.keyboardType,
    this.validator,
  });

  final String label;
  final TextEditingController controller;
  final bool editable;
  final bool obscure;
  final IconData? labelIcon;
  final TextInputType? keyboardType;
  final FormFieldValidator<String>? validator;

  OutlineInputBorder _border(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: color, width: width),
      );

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      readOnly: !editable,
      obscureText: obscure,
      obscuringCharacter: '●',
      keyboardType: keyboardType,
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      style: GoogleFonts.roboto(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: AppColors.textDark,
        letterSpacing: obscure ? 4 : null,
      ),
      decoration: InputDecoration(
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label),
            if (labelIcon != null) ...[
              const SizedBox(width: 4),
              Icon(labelIcon, size: 14, color: AppColors.textGrey),
            ],
          ],
        ),
        labelStyle: GoogleFonts.roboto(fontSize: 14, color: AppColors.textGrey),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),
        filled: true,
        fillColor: Colors.white,
        border: _border(AppColors.fieldBorder),
        enabledBorder: _border(
          editable ? AppColors.textGrey : AppColors.fieldBorder,
        ),
        focusedBorder: _border(AppColors.primary, 1.5),
        errorBorder: _border(AppColors.error),
        focusedErrorBorder: _border(AppColors.error, 1.5),
      ),
    );
  }
}
