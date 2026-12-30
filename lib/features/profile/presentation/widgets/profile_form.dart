import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../core/utils/validators/profile_validators.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../../../../core/widgets/auth_error_banner.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/user_profile_model.dart';
import '../manager/profile_cubit/profile_cubit.dart';
import '../manager/profile_cubit/profile_state.dart';
import 'profile_address_section.dart';
import 'profile_bank_section.dart';
import 'profile_personal_section.dart';

class ProfileForm extends StatefulWidget {
  const ProfileForm({
    super.key,
    required this.profile,
    required this.stateOptions,
    required this.onChangePasswordPressed,
  });

  final UserProfileModel profile;
  final List<String> stateOptions;
  final VoidCallback onChangePasswordPressed;

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  static const String _maskedPasswordDisplay = '***********';

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _pincodeController;
  late final TextEditingController _addressController;
  late final TextEditingController _cityController;
  late final TextEditingController _countryController;
  late final TextEditingController _bankAccountController;
  late final TextEditingController _accountHolderController;
  late final TextEditingController _ifscController;

  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _pincodeFocusNode = FocusNode();
  final FocusNode _addressFocusNode = FocusNode();
  final FocusNode _cityFocusNode = FocusNode();
  final FocusNode _countryFocusNode = FocusNode();
  final FocusNode _bankAccountFocusNode = FocusNode();
  final FocusNode _accountHolderFocusNode = FocusNode();
  final FocusNode _ifscFocusNode = FocusNode();

  late String? _selectedState;
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;

  @override
  void initState() {
    super.initState();
    final p = widget.profile;
    _emailController = TextEditingController(text: p.email);
    _passwordController = TextEditingController(text: _maskedPasswordDisplay);
    _pincodeController = TextEditingController(text: p.pincode);
    _addressController = TextEditingController(text: p.address);
    _cityController = TextEditingController(text: p.city);
    _countryController = TextEditingController(text: p.country);
    _bankAccountController = TextEditingController(text: p.bankAccountNumber);
    _accountHolderController = TextEditingController(text: p.accountHolderName);
    _ifscController = TextEditingController(text: p.ifscCode);
    _selectedState = p.state.isEmpty ? null : p.state;
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _pincodeController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _countryController.dispose();
    _bankAccountController.dispose();
    _accountHolderController.dispose();
    _ifscController.dispose();
    _emailFocusNode.dispose();
    _pincodeFocusNode.dispose();
    _addressFocusNode.dispose();
    _cityFocusNode.dispose();
    _countryFocusNode.dispose();
    _bankAccountFocusNode.dispose();
    _accountHolderFocusNode.dispose();
    _ifscFocusNode.dispose();
    super.dispose();
  }

  void _handleInputChanged(String _) {
    context.read<ProfileCubit>().clearFeedback();
  }

  void _handleStateChanged(String? value) {
    setState(() {
      _selectedState = value;
    });
    context.read<ProfileCubit>().clearFeedback();
  }

  void _handleSubmit() {
    final cubit = context.read<ProfileCubit>();
    if (cubit.state.isSaving) return;

    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) {
      if (_autovalidateMode != AutovalidateMode.onUserInteraction) {
        setState(() {
          _autovalidateMode = AutovalidateMode.onUserInteraction;
        });
      }
      return;
    }

    FocusScope.of(context).unfocus();
    final updated = widget.profile.copyWith(
      email: _emailController.text.trim(),
      pincode: ProfileValidators.normalizeNumericInput(_pincodeController.text),
      address: _addressController.text.trim(),
      city: _cityController.text.trim(),
      state: _selectedState?.trim() ?? '',
      country: _countryController.text.trim(),
      bankAccountNumber: ProfileValidators.normalizeNumericInput(
        _bankAccountController.text,
      ),
      accountHolderName: _accountHolderController.text.trim(),
      ifscCode: ProfileValidators.normalizeNumericInput(_ifscController.text)
          .toUpperCase(),
    );
    cubit.saveProfile(updated);
  }

  @override
  Widget build(BuildContext context) {
    final ext = context.appColors;
    final s = S.of(context);

    return AutofillGroup(
      child: Form(
        key: _formKey,
        autovalidateMode: _autovalidateMode,
        child: BlocBuilder<ProfileCubit, ProfileState>(
          buildWhen: (prev, curr) =>
              prev.status != curr.status ||
              prev.fieldErrors != curr.fieldErrors,
          builder: (context, state) {
            final enabled = !state.isSaving;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ProfilePersonalSection(
                  emailController: _emailController,
                  passwordController: _passwordController,
                  emailFocusNode: _emailFocusNode,
                  pincodeFocusNode: _pincodeFocusNode,
                  enabled: enabled,
                  emailErrorText: state.fieldErrors['email'],
                  onChanged: _handleInputChanged,
                  onChangePasswordPressed: widget.onChangePasswordPressed,
                ),
                SizedBox(height: 18.h),
                Divider(thickness: 0.5, height: 1, color: ext.divider),
                SizedBox(height: 34.h),
                ProfileAddressSection(
                  pincodeController: _pincodeController,
                  addressController: _addressController,
                  cityController: _cityController,
                  countryController: _countryController,
                  pincodeFocusNode: _pincodeFocusNode,
                  addressFocusNode: _addressFocusNode,
                  cityFocusNode: _cityFocusNode,
                  countryFocusNode: _countryFocusNode,
                  bankAccountFocusNode: _bankAccountFocusNode,
                  stateOptions: widget.stateOptions,
                  selectedState: _selectedState,
                  enabled: enabled,
                  fieldErrors: state.fieldErrors,
                  onChanged: _handleInputChanged,
                  onStateChanged: _handleStateChanged,
                ),
                SizedBox(height: 34.h),
                Divider(thickness: 0.5, height: 1, color: ext.divider),
                SizedBox(height: 32.h),
                ProfileBankSection(
                  bankAccountController: _bankAccountController,
                  accountHolderController: _accountHolderController,
                  ifscController: _ifscController,
                  bankAccountFocusNode: _bankAccountFocusNode,
                  accountHolderFocusNode: _accountHolderFocusNode,
                  ifscFocusNode: _ifscFocusNode,
                  enabled: enabled,
                  fieldErrors: state.fieldErrors,
                  onChanged: _handleInputChanged,
                  onSubmit: _handleSubmit,
                ),
                if (state.status == ProfileStatus.saveError) ...[
                  SizedBox(height: 20.h),
                  AuthErrorBanner(message: s.profileSaveErrorMessage),
                ],
                SizedBox(height: 34.h),
                AppPrimaryButton(
                  label: s.profileSaveButton,
                  isLoading: state.isSaving,
                  onPressed: _handleSubmit,
                  height: 52.h,
                  borderRadius: 8.r,
                  textStyle: AppTextStyles.semiBold15,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
