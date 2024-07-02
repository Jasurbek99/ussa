import 'package:services_app/utils/resources.dart';

class AuthFormfield extends StatelessWidget {
  const AuthFormfield({
    super.key,
    required this.isLogIn,
    required this.isPasswordForgotten,
    // required this.errorMessage,
    required this.phoneController,
    required this.passwordController,
    required this.firstnameController,
    required this.addressController,
    required this.passwordForgotButtonTap,
  });
  final bool isLogIn;
  final bool isPasswordForgotten;
  // final String errorMessage;
  final TextEditingController phoneController;
  final TextEditingController passwordController;
  final TextEditingController firstnameController;
  final TextEditingController addressController;
  final Function() passwordForgotButtonTap;

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomTextField(
          controller: phoneController,
          helperText: AppLocalizations.of(context)!.phoneNumber.toUpperCase(),
          hintText: '+993 ',
          isPhone: true,
          inputType: TextInputType.phone,
        ),
        Gap(25 * ratio),
        !isPasswordForgotten
            ? CustomTextField(
                controller: passwordController,
                helperText:
                    AppLocalizations.of(context)!.password.toUpperCase(),
                hintText: '********',
                isPhone: false,
                inputType: TextInputType.visiblePassword,
                obscureText: true,
              )
            : const SizedBox(),
        (isLogIn && !isPasswordForgotten)
            ? TextButton(
                onPressed: passwordForgotButtonTap,
                child: Text(
                  AppLocalizations.of(context)!.forgotPassword,
                  style: Fonts()
                      .s12w500(ratio)
                      .copyWith(color: AppColors.activeColor),
                ),
              )
            : const SizedBox(),
        Gap(25 * ratio),
        !isLogIn
            ? CustomTextField(
                controller: firstnameController,
                helperText:
                    AppLocalizations.of(context)!.fullName.toUpperCase(),
                hintText: 'Arslan Nepesow',
                isPhone: false,
                inputType: TextInputType.name,
              )
            : const SizedBox(),
        Gap(25 * ratio),
        !isLogIn
            ? CustomTextField(
                controller: addressController,
                helperText: AppLocalizations.of(context)!.address.toUpperCase(),
                hintText: '10yyl Abadanchylyk koche, jay 12, oy 20',
                isPhone: false,
                inputType: TextInputType.streetAddress,
              )
            : const SizedBox(),
        !isLogIn ? Gap(40 * ratio) : const SizedBox(),
        !isLogIn ? const TermsCheckbox() : const SizedBox(),
        isPasswordForgotten ? const ForgotDescription() : const SizedBox()
      ],
    );
  }
}
