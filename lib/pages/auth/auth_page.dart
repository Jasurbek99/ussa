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
    listenControllers();
  }

  bool checkInputs(AuthProvider provider) {
    return phoneController.text.length == 8 &&
        firstnameController.text.length > 10 &&
        addressController.text.length > 10 &&
        passwordController.text.length > 4 &&
        provider.checkBoxValue == true;
  }

  listenControllers() {
    phoneController.addListener(() {
      setState(() {});
    });
    passwordController.addListener(() {
      setState(() {});
    });
    firstnameController.addListener(() {
      setState(() {});
    });
    addressController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    super.dispose();
    phoneController.dispose();
    passwordController.dispose();
    firstnameController.dispose();
    addressController.dispose();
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
          surfaceTintColor: Colors.transparent,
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
                      .setTopPadding(0 * ratio)
                      .copyWith(bottom: 25 * ratio),
                  child: Text(
                    isLogIn
                        ? AppLocalizations.of(context)!.toLogIn
                        : AppLocalizations.of(context)!.toSignUp,
                    style: Fonts().s30w500(ratio),
                  ),
                ),
                AuthFormfield(
                  isLogIn: isLogIn,
                  isPasswordForgotten: isPasswordForgotten,
                  // errorMessage: errorMessage,
                  phoneController: phoneController,
                  passwordController: passwordController,
                  firstnameController: firstnameController,
                  addressController: addressController,
                  passwordForgotButtonTap: () {
                    setState(() {
                      isPasswordForgotten = !isPasswordForgotten;
                      errorMessage = '';
                    });
                  },
                ),
                (errorMessage.isNotEmpty)
                    ? Padding(
                        padding: AppConstants().setTopPadding(30 * ratio),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              errorMessage,
                              style: Fonts()
                                  .s12w400(ratio)
                                  .copyWith(color: AppColors.errorColor),
                            ),
                          ],
                        ),
                      )
                    : SizedBox(
                        height: 30 * ratio,
                      ),
                CustomButton(
                  isFilled: true,
                  label: AppLocalizations.of(context)!.toContinue,
                  onTap: () {
                    var newUser = UserModel(
                        id: 0, //here we don't use this
                        phoneNumber: phoneController.text,
                        firstName: firstnameController.text,
                        address: addressController.text,
                        password: passwordController.text,
                        subscription: null);
                    log(provider.checkBoxValue.toString());
                    log(checkInputs(provider).toString());
                    if (!isLogIn && checkInputs(provider) == false) {
                      setState(() {
                        errorMessage =
                            AppLocalizations.of(context)!.wentWrongMsg;
                      });
                    }
                    if (!isLogIn && checkInputs(provider) == true) {
                      provider.registerUser(newUser).then((response) {
                        log(response.toString());
                        if (response!.statusCode == 400) {
                          log(response.data['message'].toString());
                          setState(() {
                            errorMessage = response.data['message'];
                          });
                        } else if (response.statusCode == 201) {
                          activeKey.currentState!
                              .push(RouterHelper().getRouteBuilder(
                            context,
                            OtpPage(
                              phoneNumber: phoneController.text,
                            ),
                          ));
                        }
                      });
                    } else if (isLogIn && !isPasswordForgotten) {
                      provider
                          .loginUser(newUser.phoneNumber, newUser.password)
                          .then((response) {
                        if (response!.statusCode == 400) {
                          setState(() {
                            errorMessage =
                                AppLocalizations.of(context)!.authErrorMsg;
                          });
                        } else if (response.statusCode == 200) {
                          Fluttertoast.showToast(
                            msg: AppLocalizations.of(context)!.successLogin,
                            fontSize: 18,
                          );
                          activeKey.currentState!.pushReplacement(
                            RouterHelper().getRouteBuilder(
                              context,
                              ShowSuccessPage(
                                successMessage:
                                    AppLocalizations.of(context)!.successLogin,
                                buttonLabel:
                                    AppLocalizations.of(context)!.toContinue,
                              ),
                            ),
                          );
                        }
                      });
                    } else if (isLogIn && isPasswordForgotten) {
                      provider
                          .forgotPassword(phoneController.text)
                          .then((value) {
                        activeKey.currentState!.push(
                          RouterHelper().getRouteBuilder(
                            context,
                            NewPasswordPage(
                              phone: phoneController.text,
                            ),
                          ),
                        );
                      });
                    }
                  },
                  canTap: true,
                  iconAsset: 'assets/icons/check_circle.png',
                ),
                // Gap(5 * ratio),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    !isPasswordForgotten
                        ? Text(
                            isLogIn
                                ? AppLocalizations.of(context)!.dontHaveAccount
                                : AppLocalizations.of(context)!.haveAccount,
                            style: Fonts().s12w400(ratio),
                          )
                        : const SizedBox(),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          isLogIn = !isLogIn;
                          isPasswordForgotten = false;
                          errorMessage = '';
                        });
                      },
                      child: Text(
                        isLogIn
                            ? AppLocalizations.of(context)!.signUp
                            : AppLocalizations.of(context)!.logIn,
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
                                errorMessage = '';
                              });
                            },
                            child: Text(
                              AppLocalizations.of(context)!.logIn,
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
