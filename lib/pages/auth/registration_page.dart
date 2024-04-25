import 'package:services_app/utils/resources.dart';

class RegistrationpPage extends StatefulWidget {
  const RegistrationpPage({
    super.key,
    required this.isLogIn,
  });
  final bool isLogIn;

  @override
  State<RegistrationpPage> createState() => _RegistrationpPageState();
}

class _RegistrationpPageState extends State<RegistrationpPage> {
  late bool isLogIn;
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController firstnameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  @override
  void initState() {
    isLogIn = widget.isLogIn;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    var activeKey = context.read<PagesKeyProvider>().activePageKey;
    var provider = context.read<RegistrationProvider>();
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              FocusScope.of(context).unfocus();
              activeKey.currentState!.pop();
            },
          ),
        ),
        body: Padding(
          padding: AppConstants().setHPadding(20 * ratio),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: AppConstants()
                      .setTopPadding(45 * ratio)
                      .copyWith(bottom: 65 * ratio),
                  child: Text(
                    isLogIn ? 'Log In' : 'Sign Up',
                    style: Fonts().s40w500(ratio),
                  ),
                ),
                CustomTextField(
                  controller: phoneController,
                  helperText: 'PHONE NUMBER',
                  hintText: '+993 ',
                  isPhone: true,
                  inputType: TextInputType.phone,
                ),
                Gap(25 * ratio),
                CustomTextField(
                  controller: passwordController,
                  helperText: 'PASSWORD',
                  hintText: '********',
                  isPhone: false,
                  inputType: TextInputType.visiblePassword,
                ),

                Gap(25 * ratio),
                !isLogIn
                    ? CustomTextField(
                        controller: firstnameController,
                        helperText: 'NAME',
                        hintText: 'Arslan',
                        isPhone: false,
                        inputType: TextInputType.name,
                      )
                    : const SizedBox(),
                Gap(25 * ratio),
                !isLogIn
                    ? CustomTextField(
                        controller: addressController,
                        helperText: 'ADDRESS',
                        hintText: '10yyl Abadanchylyk koche, jay 12, oy 20',
                        isPhone: false,
                        inputType: TextInputType.streetAddress,
                      )
                    : const SizedBox(),
                !isLogIn ? Gap(40 * ratio) : const SizedBox(),
                !isLogIn ? const TermsCheckbox() : const LoginDescription(),
                Padding(
                  padding: AppConstants().setTopPadding(55 * ratio),
                  child: CustomButton(
                    isFilled: true,
                    label: 'Dowam et',
                    onTap: () {
                      var newUser = UserModel(
                        id: 1,
                        phoneNumber: phoneController.text,
                        firstName: firstnameController.text,
                        lastName: addressController.text,
                        address: '',
                        password: passwordController.text,
                      );
                      !isLogIn
                          ? provider.registerUser(newUser).then(
                                (value) => activeKey.currentState!
                                    .push(RouterHelper().getRouteBuilder(
                                  context,
                                  OtpPage(
                                    phoneNumber: phoneController.text,
                                  ),
                                )),
                              )
                          : provider
                              .loginUser(newUser.phoneNumber, newUser.password)
                              .then((value) {
                              activeKey.currentState!.pop(context);
                            });
                    },
                    iconAsset: 'assets/icons/check_circle.png',
                  ),
                ),
                // Gap(5 * ratio),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      isLogIn
                          ? 'Don\'t have an account?'
                          : 'Already have an account? Log in',
                      style: Fonts().s12w400(ratio),
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          isLogIn = !isLogIn;
                        });
                      },
                      child: Text(
                        isLogIn ? 'Sign up' : 'Log in',
                        style: Fonts()
                            .s12w500(ratio)
                            .copyWith(color: AppColors.activeColor),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
