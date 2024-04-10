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
  final TextEditingController lastnameController = TextEditingController();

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
                ),
                Gap(25 * ratio),
                CustomTextField(
                  controller: passwordController,
                  helperText: 'PASSWORD',
                  hintText: '********',
                  isPhone: false,
                ),
                Gap(25 * ratio),
                !isLogIn
                    ? CustomTextField(
                        controller: firstnameController,
                        helperText: 'NAME',
                        hintText: 'Arslan',
                        isPhone: false,
                      )
                    : const SizedBox(),
                // Gap(25 * ratio),
                // !isLogIn
                //     ? CustomTextField(
                //         controller: lastnameController,
                //         helperText: 'LAST NAME',
                //         hintText: 'Myradow',
                //         isPhone: false,
                //       )
                //     : const SizedBox(),
                Gap(25 * ratio),
                !isLogIn
                    ? CustomTextField(
                        controller: lastnameController,
                        helperText: 'ADDRESS',
                        hintText: '10yyl Abadanchylyk koche, jay 12, oy 20',
                        isPhone: false,
                      )
                    : const SizedBox(),
                !isLogIn ? Gap(40 * ratio) : const SizedBox(),
                !isLogIn ? const TermsCheckbox() : const LoginDescription(),
                Padding(
                  padding: AppConstants().setTopPadding(55 * ratio),
                  child: CustomButton(
                    isFilled: true,
                    label: 'Save',
                    onTap: () {
                      var newUser = UserModel(
                        id: 1,
                        phoneNumber: phoneController.text,
                        firstName: firstnameController.text,
                        lastName: lastnameController.text,
                        address: '',
                        password: passwordController.text,
                      );
                      provider.getUserData(newUser);
                      RouterHelper().push(
                        context,
                        const SmsConfirmation(),
                      );
                    },
                    iconAsset: 'assets/icons/check_circle.png',
                  ),
                ),
                Gap(20 * ratio),
                isLogIn
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Don\'t have an account?',
                            style: Fonts().s12w400(ratio),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              'Sign up',
                              style: Fonts()
                                  .s12w500(ratio)
                                  .copyWith(color: AppColors.activeColor),
                            ),
                          ),
                        ],
                      )
                    : const SizedBox(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
