import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';

class ProfileStateDropdownField extends StatelessWidget {
  const ProfileStateDropdownField({
    super.key,
    required this.label,
    required this.hintText,
    required this.options,
    required this.selectedValue,
    required this.enabled,
    required this.onChanged,
    this.validator,
    this.errorText,
  });

  static const String chevronIconAsset = 'assets/icons/ic_chevron_down.svg';

  final String label;
  final String hintText;
  final List<String> options;
  final String? selectedValue;
  final bool enabled;
  final ValueChanged<String?> onChanged;
  final FormFieldValidator<String>? validator;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final ext = context.appColors;
    final borderRadius = BorderRadius.circular(8.r);
    final resolvedValue =
        selectedValue != null && options.contains(selectedValue)
        ? selectedValue
        : null;

    OutlineInputBorder buildBorder(Color color, {double width = 1}) {
      return OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 15.h,
      children: [
        Text(
          label,
          style: AppTextStyles.regular12.copyWith(color: colorScheme.onSurface),
          textAlign: TextAlign.start,
        ),
        DropdownButtonFormField<String>(
          initialValue: resolvedValue,
          isExpanded: true,
          validator: validator,
          onChanged: enabled ? onChanged : null,
          dropdownColor: colorScheme.surface,
          borderRadius: borderRadius,
          icon: SvgPicture.asset(
            chevronIconAsset,
            width: 20.w,
            height: 10.h,
            colorFilter: ColorFilter.mode(ext.dropdownChevron, BlendMode.srcIn),
          ),
          style: AppTextStyles.medium14.copyWith(color: colorScheme.onSurface),
          hint: Text(
            hintText,
            style: AppTextStyles.medium14.copyWith(color: ext.textSecondary),
            overflow: TextOverflow.ellipsis,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: colorScheme.surface,
            errorText: errorText,
            errorMaxLines: 2,
            contentPadding: EdgeInsetsDirectional.only(
              start: 20.w,
              end: 11.w,
              top: 14.h,
              bottom: 14.h,
            ),
            border: buildBorder(colorScheme.outlineVariant),
            enabledBorder: buildBorder(colorScheme.outlineVariant),
            focusedBorder: buildBorder(colorScheme.primary, width: 1.5),
            errorBorder: buildBorder(colorScheme.error, width: 1.5),
            focusedErrorBorder: buildBorder(colorScheme.error, width: 1.5),
          ),
          items: options
              .map(
                (option) => DropdownMenuItem<String>(
                  value: option,
                  child: Text(
                    option,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.medium14.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                ),
              )
              .toList(growable: false),
        ),
      ],
    );
  }
}
