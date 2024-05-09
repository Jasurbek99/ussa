import 'package:services_app/utils/resources.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({
    super.key,
    required this.isLogIn,
  });
  final bool isLogIn;

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  late bool isLogIn;
  bool isPasswordForgotten = false;
  String errorMessage = '';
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
    var provider = context.read<AuthProvider>();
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
                AuthFormfield(
                  isLogIn: isLogIn,
                  isPasswordForgotten: isPasswordForgotten,
                  errorMessage: errorMessage,
                  phoneController: phoneController,
                  passwordController: passwordController,
                  firstnameController: firstnameController,
                  addressController: addressController,
                  passwordForgotButtonTap: () {
                    setState(() {
                      isPasswordForgotten = !isPasswordForgotten;
                    });
                  },
                ),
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
                          address: addressController.text,
                          password: passwordController.text,
                          subscription: null);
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
                          : isLogIn && !isPasswordForgotten
                              ? provider
                                  .loginUser(
                                      newUser.phoneNumber, newUser.password)
                                  .then((response) {
                                  if (response!.statusCode == 400) {
                                    setState(() {
                                      errorMessage =
                                          'Phone number or password is incorrect';
                                    });
                                  } else if (response.statusCode == 200) {
                                    activeKey.currentState!.pop(context);
                                  }
                                })
                              : provider
                                  .forgotPassword(phoneController.text)
                                  .then((value) {
                                  activeKey.currentState!.push(
                                    RouterHelper().getRouteBuilder(
                                      context,
                                      const NewPasswordPage(),
                                    ),
                                  );
                                });
                    },
                    iconAsset: 'assets/icons/check_circle.png',
                  ),
                ),
                // Gap(5 * ratio),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    !isPasswordForgotten
                        ? Text(
                            isLogIn
                                ? 'Don\'t have an account?'
                                : 'Already have an account?',
                            style: Fonts().s12w400(ratio),
                          )
                        : const SizedBox(),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          isLogIn = !isLogIn;
                          isPasswordForgotten = false;
                        });
                      },
                      child: Text(
                        isLogIn ? 'Sign up' : 'Log in',
                        style: Fonts()
                            .s12w500(ratio)
                            .copyWith(color: AppColors.activeColor),
                      ),
                    ),
                    isPasswordForgotten
                        ? Text(
                            '/',
                            style: Fonts().s12w400(ratio),
                          )
                        : const SizedBox(),
                    isPasswordForgotten
                        ? TextButton(
                            onPressed: () {
                              setState(() {
                                isLogIn = true;
                                isPasswordForgotten = false;
                              });
                            },
                            child: Text(
                              'Log in',
                              style: Fonts()
                                  .s12w500(ratio)
                                  .copyWith(color: AppColors.activeColor),
                            ),
                          )
                        : const SizedBox(),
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
