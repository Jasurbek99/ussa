import 'package:services_app/models/self_model.dart';
import 'package:services_app/utils/resources.dart';

class UpdateUserDataPage extends StatefulWidget {
  const UpdateUserDataPage({super.key});

  @override
  State<UpdateUserDataPage> createState() => _UpdateUserDataPageState();
}

class _UpdateUserDataPageState extends State<UpdateUserDataPage> {
  late final TextEditingController phoneController;
  late final TextEditingController nameController;
  late final TextEditingController addressController;

  @override
  void initState() {
    phoneController = TextEditingController(
        text:
            '+993 ${Provider.of<AuthProvider>(context, listen: false).selfDetails!.phone}')
      ..addListener(() {
        setState(() {});
      });
    nameController = TextEditingController(
        text:
            Provider.of<AuthProvider>(context, listen: false).selfDetails!.name)
      ..addListener(() {
        setState(() {});
      });
    addressController = TextEditingController(
        text: Provider.of<AuthProvider>(context, listen: false)
            .selfDetails!
            .address)
      ..addListener(() {
        setState(() {});
      });
    super.initState();
  }

  bool checkInputs(SelfModel selfDetails) {
    return (phoneController.text.substring(5) != selfDetails.phone ||
            nameController.text != selfDetails.name ||
            addressController.text != selfDetails.address) &&
        (phoneController.text.startsWith('+993') &&
            phoneController.text.replaceAll(' ', '').length == 12);
  }

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    var activeKey = context.read<PagesKeyProvider>().activePageKey;
    final authProvider = context.read<AuthProvider>();
    final selfDetails = authProvider.selfDetails;
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.appWhite,
        appBar: AppBar(
            backgroundColor: AppColors.appWhite,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            title: Text(
              AppLocalizations.of(context)!.personalInfo,
              style: Fonts().s20w500(ratio),
            )),
        body: SingleChildScrollView(
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomTextField(
                    label:
                        AppLocalizations.of(context)!.phoneNumber.toUpperCase(),
                    controller: phoneController,
                    inputType: TextInputType.number,
                  ),
                  Gap(20 * ratio),
                  CustomTextField(
                    label: AppLocalizations.of(context)!.fullName.toUpperCase(),
                    controller: nameController,
                    inputType: TextInputType.name,
                  ),
                  Gap(20 * ratio),
                  CustomTextField(
                    label: AppLocalizations.of(context)!.address.toUpperCase(),
                    controller: addressController,
                    inputType: TextInputType.name,
                  ),
                ],
              ),
              Padding(
                padding: AppConstants().setVPadding(20 * ratio),
                child: CustomButton(
                  isFilled: true,
                  label: AppLocalizations.of(context)!.toContinue,
                  onTap: () {
                    var phone = phoneController.text;
                    UserModel user = UserModel(
                        id: 1,
                        phoneNumber: phone.substring(phone.length - 8),
                        firstName: nameController.text,
                        address: addressController.text,
                        password: 'password',
                        subscription: null);
                    authProvider.updateUserData(user).then((value) {
                      activeKey.currentState!.pop();
                      activeKey.currentState!.pushReplacement(
                        RouterHelper().getRouteBuilder(
                          context,
                          ShowSuccessPage(
                            successMessage:
                                'Personal information has been updated successfully!',
                            buttonLabel:
                                AppLocalizations.of(context)!.toContinue,
                          ),
                        ),
                      );
                    });
                  },
                  canTap: checkInputs(selfDetails!),
                  iconAsset: 'assets/icons/check_circle.png',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
    required this.inputType,
  });
  final String label;
  final TextEditingController controller;
  final TextInputType inputType;

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Padding(
      padding: AppConstants().setHPadding(20 * ratio),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Fonts().s12w400(ratio),
          ),
          Gap(6 * ratio),
          Container(
            height: 48 * ratio,
            width: double.infinity,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.smsCodeContainer,
              borderRadius: BorderRadius.circular(6),
            ),
            child: TextField(
              controller: controller,
              keyboardType: inputType,
              decoration: InputDecoration(
                contentPadding: AppConstants().setHPadding(10 * ratio),
                border: InputBorder.none,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: const BorderSide(color: AppColors.activeColor),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
