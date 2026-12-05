import "package:e_commerce_app/features/authentication/screens/signup.widgets/verify_email.dart";
import "package:e_commerce_app/utils/constants/colours.dart";
import "package:e_commerce_app/utils/constants/sizes.dart";
import "package:e_commerce_app/utils/constants/text_strings.dart";
import "package:flutter/material.dart";

class SignupForm extends StatefulWidget {
  const SignupForm({super.key, this.onValidSubmit});

  final VoidCallback? onValidSubmit;

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  final _formKey = GlobalKey<FormState>();
  bool _acceptedTerms = false;
  bool _obscurePassword = true;
  bool _submitted = false;

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppTexts.requiredField;
    }
    return null;
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    setState(() {
      _submitted = true;
    });

    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid || !_acceptedTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            !_acceptedTerms
                ? AppTexts.signUpTermsRequiredMessage
                : AppTexts.signUpRequiredMessage,
          ),
        ),
      );
      return;
    }

    if (widget.onValidSubmit != null) {
      widget.onValidSubmit!();
    } else {
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => const VerifyEmailScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final linkColor = dark ? AppColours.white : AppColours.primary;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  decoration: InputDecoration(
                    labelText: AppTexts.firstNameLabel,
                    prefixIcon: const Icon(Icons.person_outline),
                  ),
                  validator: _requiredValidator,
                ),
              ),
              const SizedBox(width: AppSizes.spaceBtwInputFields),
              Expanded(
                child: TextFormField(
                  decoration: InputDecoration(
                    labelText: AppTexts.lastNameLabel,
                    prefixIcon: const Icon(Icons.person_outline),
                  ),
                  validator: _requiredValidator,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSizes.spaceBtwInputFields),
          TextFormField(
            decoration: InputDecoration(
              labelText: AppTexts.usernameLabel,
              prefixIcon: const Icon(Icons.person_outline),
            ),
            validator: _requiredValidator,
          ),
          const SizedBox(height: AppSizes.spaceBtwInputFields),
          TextFormField(
            decoration: InputDecoration(
              labelText: AppTexts.signUpEmailLabel,
              hintText: AppTexts.signUpEmailHint,
              prefixIcon: const Icon(Icons.email_outlined),
            ),
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return AppTexts.emailRequiredError;
              }
              if (!value.contains("@")) {
                return AppTexts.emailInvalidError;
              }
              return null;
            },
          ),
          const SizedBox(height: AppSizes.spaceBtwInputFields),
          TextFormField(
            decoration: InputDecoration(
              labelText: AppTexts.phoneNumberLabel,
              prefixIcon: const Icon(Icons.phone_outlined),
            ),
            keyboardType: TextInputType.phone,
            validator: _requiredValidator,
          ),
          const SizedBox(height: AppSizes.spaceBtwInputFields),
          TextFormField(
            obscureText: _obscurePassword,
            decoration: InputDecoration(
              labelText: AppTexts.signUpPasswordLabel,
              hintText: AppTexts.signUpPasswordHint,
              prefixIcon: const Icon(Icons.lock_outlined),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
                onPressed: () {
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return AppTexts.passwordRequiredError;
              }
              if (value.length < 6) {
                return AppTexts.passwordLengthError;
              }
              return null;
            },
          ),
          const SizedBox(height: AppSizes.spaceBtwInputFields),
          Row(
            children: [
              Checkbox(
                value: _acceptedTerms,
                onChanged: (value) {
                  setState(() {
                    _acceptedTerms = value ?? false;
                  });
                },
              ),
              const SizedBox(width: AppSizes.sm),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    style: Theme.of(context).textTheme.bodyMedium,
                    children: [
                      const TextSpan(text: AppTexts.signUpTermsPrefix),
                      TextSpan(
                        text: AppTexts.termsAndConditions,
                        style: TextStyle(
                          color: linkColor,
                          decoration: TextDecoration.underline,
                          decorationColor: linkColor,
                        ),
                      ),
                      const TextSpan(text: AppTexts.signUpTermsConnector),
                      TextSpan(
                        text: AppTexts.privacyPolicy,
                        style: TextStyle(
                          color: linkColor,
                          decoration: TextDecoration.underline,
                          decorationColor: linkColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          if (_submitted && !_acceptedTerms)
            const Padding(
              padding: EdgeInsets.only(left: AppSizes.md),
              child: Text(
                AppTexts.signUpAcceptTermsError,
                style: TextStyle(color: AppColours.error),
              ),
            ),
          const SizedBox(height: AppSizes.spaceBtwInputFields),
          ElevatedButton(
            onPressed: _submit,
            child: const Text(AppTexts.signUpButton),
          ),
        ],
      ),
    );
  }
}
