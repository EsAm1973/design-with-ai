import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/validators/profile_validators.dart';
import '../../../../core/widgets/app_labeled_text_field.dart';
import '../../../../generated/l10n.dart';
import 'profile_section_header.dart';

class ProfileBankSection extends StatelessWidget {
  const ProfileBankSection({
    super.key,
    required this.bankAccountController,
    required this.accountHolderController,
    required this.ifscController,
    required this.bankAccountFocusNode,
    required this.accountHolderFocusNode,
    required this.ifscFocusNode,
    required this.enabled,
    required this.onChanged,
    required this.onSubmit,
    this.fieldErrors = const {},
  });

  final TextEditingController bankAccountController;
  final TextEditingController accountHolderController;
  final TextEditingController ifscController;
  final FocusNode bankAccountFocusNode;
  final FocusNode accountHolderFocusNode;
  final FocusNode ifscFocusNode;
  final bool enabled;
  final ValueChanged<String> onChanged;
  final VoidCallback onSubmit;
  final Map<String, String> fieldErrors;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ProfileSectionHeader(title: s.profileBankAccountDetailsTitle),
        SizedBox(height: 24.h),
        AppLabeledTextField(
          label: s.profileBankAccountNumberLabel,
          controller: bankAccountController,
          focusNode: bankAccountFocusNode,
          hintText: s.profileBankAccountNumberHint,
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
          textDirection: TextDirection.ltr,
          autocorrect: false,
          enableSuggestions: false,
          enabled: enabled,
          errorText: fieldErrors['bankAccountNumber'],
          validator: (value) => ProfileValidators.validateRequiredNumeric(
            value,
            emptyMessage: s.profileFieldRequiredError(
              s.profileBankAccountNumberLabel,
            ),
          ),
          onChanged: onChanged,
          onFieldSubmitted: (_) => accountHolderFocusNode.requestFocus(),
        ),
        SizedBox(height: 28.h),
        AppLabeledTextField(
          label: s.profileAccountHolderNameLabel,
          controller: accountHolderController,
          focusNode: accountHolderFocusNode,
          hintText: s.profileAccountHolderNameHint,
          keyboardType: TextInputType.name,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.name],
          enabled: enabled,
          errorText: fieldErrors['accountHolderName'],
          validator: (value) => ProfileValidators.validateRequired(
            value,
            emptyMessage: s.profileFieldRequiredError(
              s.profileAccountHolderNameLabel,
            ),
          ),
          onChanged: onChanged,
          onFieldSubmitted: (_) => ifscFocusNode.requestFocus(),
        ),
        SizedBox(height: 28.h),
        AppLabeledTextField(
          label: s.profileIfscCodeLabel,
          controller: ifscController,
          focusNode: ifscFocusNode,
          hintText: s.profileIfscCodeHint,
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.done,
          textCapitalization: TextCapitalization.characters,
          textDirection: TextDirection.ltr,
          autocorrect: false,
          enableSuggestions: false,
          enabled: enabled,
          errorText: fieldErrors['ifscCode'],
          validator: (value) => ProfileValidators.validateRequiredNumeric(
            value,
            emptyMessage: s.profileFieldRequiredError(s.profileIfscCodeLabel),
          ),
          onChanged: onChanged,
          onFieldSubmitted: (_) => onSubmit(),
        ),
      ],
    );
  }
}
