import 'package:flutter/material.dart';

import '../core/app_colors.dart';

class GenderSelector extends FormField<String> {
  GenderSelector({
    super.key,
    super.initialValue,
    super.validator,
    ValueChanged<String>? onChanged,
    bool enabled = true,
  }) : super(
         builder: (state) {
           final theme = Theme.of(state.context);
           return Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               Wrap(
                 spacing: 12,
                 runSpacing: 8,
                 children: [
                   for (final option in options.entries)
                     ChoiceChip(
                       label: Text(option.value),
                       selected: state.value == option.key,
                       showCheckmark: false,
                       onSelected: enabled
                           ? (_) {
                               state.didChange(option.key);
                               onChanged?.call(option.key);
                             }
                           : null,
                       selectedColor: AppColors.primary,
                       backgroundColor: AppColors.chipGrey,
                       labelStyle: TextStyle(
                         color: state.value == option.key
                             ? Colors.white
                             : AppColors.textGrey,
                         fontWeight: FontWeight.w500,
                       ),
                       side: BorderSide.none,
                       shape: RoundedRectangleBorder(
                         borderRadius: BorderRadius.circular(20),
                       ),
                       padding: const EdgeInsets.symmetric(
                         horizontal: 16,
                         vertical: 10,
                       ),
                     ),
                 ],
               ),
               if (state.hasError)
                 Padding(
                   padding: const EdgeInsets.only(left: 12, top: 6),
                   child: Text(
                     state.errorText!,
                     style: theme.textTheme.bodySmall?.copyWith(
                       color: AppColors.error,
                     ),
                   ),
                 ),
             ],
           );
         },
       );

  static const options = {'male': 'Male', 'female': 'Female', 'other': 'Other'};
}
