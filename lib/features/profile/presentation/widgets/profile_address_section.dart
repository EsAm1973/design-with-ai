import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/validators/profile_validators.dart';
import '../../../../core/widgets/app_labeled_text_field.dart';
import '../../../../generated/l10n.dart';
import 'profile_section_header.dart';
import 'profile_state_dropdown_field.dart';

class ProfileAddressSection extends StatelessWidget {
  const ProfileAddressSection({
    super.key,
    required this.pincodeController,
    required this.addressController,
    required this.cityController,
    required this.countryController,
    required this.pincodeFocusNode,
    required this.addressFocusNode,
    required this.cityFocusNode,
    required this.countryFocusNode,
    required this.bankAccountFocusNode,
    required this.stateOptions,
    required this.selectedState,
    required this.enabled,
    required this.onChanged,
    required this.onStateChanged,
    this.fieldErrors = const {},
  });

  final TextEditingController pincodeController;
  final TextEditingController addressController;
  final TextEditingController cityController;
  final TextEditingController countryController;
  final FocusNode pincodeFocusNode;
  final FocusNode addressFocusNode;
  final FocusNode cityFocusNode;
  final FocusNode countryFocusNode;
  final FocusNode bankAccountFocusNode;
  final List<String> stateOptions;
  final String? selectedState;
  final bool enabled;
  final ValueChanged<String> onChanged;
  final ValueChanged<String?> onStateChanged;
  final Map<String, String> fieldErrors;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ProfileSectionHeader(title: s.profileBusinessAddressTitle),
        SizedBox(height: 22.h),
        AppLabeledTextField(
          label: s.profilePincodeLabel,
          controller: pincodeController,
          focusNode: pincodeFocusNode,
          hintText: s.profilePincodeHint,
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.postalCode],
          textDirection: TextDirection.ltr,
          autocorrect: false,
          enabled: enabled,
          errorText: fieldErrors['pincode'],
          validator: (value) => ProfileValidators.validateRequiredNumeric(
            value,
            emptyMessage: s.profileFieldRequiredError(s.profilePincodeLabel),
          ),
          onChanged: onChanged,
          onFieldSubmitted: (_) => addressFocusNode.requestFocus(),
        ),
        SizedBox(height: 28.h),
        AppLabeledTextField(
          label: s.profileAddressLabel,
          controller: addressController,
          focusNode: addressFocusNode,
          hintText: s.profileAddressHint,
          keyboardType: TextInputType.streetAddress,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.fullStreetAddress],
          enabled: enabled,
          errorText: fieldErrors['address'],
          validator: (value) => ProfileValidators.validateRequired(
            value,
            emptyMessage: s.profileFieldRequiredError(s.profileAddressLabel),
          ),
          onChanged: onChanged,
          onFieldSubmitted: (_) => cityFocusNode.requestFocus(),
        ),
        SizedBox(height: 28.h),
        AppLabeledTextField(
          label: s.profileCityLabel,
          controller: cityController,
          focusNode: cityFocusNode,
          hintText: s.profileCityHint,
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.addressCity],
          enabled: enabled,
          errorText: fieldErrors['city'],
          validator: (value) => ProfileValidators.validateRequired(
            value,
            emptyMessage: s.profileFieldRequiredError(s.profileCityLabel),
          ),
          onChanged: onChanged,
          onFieldSubmitted: (_) => FocusScope.of(context).unfocus(),
        ),
        SizedBox(height: 28.h),
        ProfileStateDropdownField(
          label: s.profileStateLabel,
          hintText: s.profileStateHint,
          options: stateOptions,
          selectedValue: selectedState,
          enabled: enabled,
          errorText: fieldErrors['state'],
          validator: (value) => ProfileValidators.validateSelection(
            value,
            emptyMessage: s.profileFieldRequiredError(s.profileStateLabel),
          ),
          onChanged: onStateChanged,
        ),
        SizedBox(height: 28.h),
        AppLabeledTextField(
          label: s.profileCountryLabel,
          controller: countryController,
          focusNode: countryFocusNode,
          hintText: s.profileCountryHint,
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.countryName],
          enabled: enabled,
          errorText: fieldErrors['country'],
          validator: (value) => ProfileValidators.validateRequired(
            value,
            emptyMessage: s.profileFieldRequiredError(s.profileCountryLabel),
          ),
          onChanged: onChanged,
          onFieldSubmitted: (_) => bankAccountFocusNode.requestFocus(),
        ),
      ],
    );
  }
}
