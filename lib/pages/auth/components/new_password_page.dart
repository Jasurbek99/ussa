import 'package:services_app/utils/resources.dart';

class NewPasswordPage extends StatefulWidget {
  const NewPasswordPage({
    super.key,
    required this.phone,
  });
  final String phone;

  @override
  State<NewPasswordPage> createState() => _NewPasswordPageState();
}

class _NewPasswordPageState extends State<NewPasswordPage> {
  final TextEditingController otpController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    var activeKey = context.read<PagesKeyProvider>().activePageKey;
    var provider = context.read<AuthProvider>();
    return Scaffold(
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
                  'New Password',
                  style: Fonts().s40w500(ratio),
                ),
              ),
              CustomTextField(
                controller: otpController,
                helperText: 'One Time Password',
                hintText: 'xxxxxx',
                isPhone: false,
                inputType: TextInputType.number,
              ),
              Gap(25 * ratio),
              CustomTextField(
                controller: passwordController,
                helperText: 'NEW PASSWORD',
                hintText: '********',
                isPhone: false,
                inputType: TextInputType.visiblePassword,
              ),
              Gap(25 * ratio),
              CustomButton(
                isFilled: true,
                label: AppLocalizations.of(context)!.toContinue,
                onTap: () {
                  provider
                      .verifyNewPassword(widget.phone, passwordController.text,
                          otpController.text)
                      .then((response) {
                    if (response != null && response.statusCode == 200) {
                      activeKey.currentState!.pop(context);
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
                },
                canTap: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
