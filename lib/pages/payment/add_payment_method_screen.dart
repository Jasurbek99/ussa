import 'package:services_app/utils/resources.dart';

class AddPaymentMethodScreen extends StatefulWidget {
  const AddPaymentMethodScreen({super.key});

  @override
  State<AddPaymentMethodScreen> createState() => _AddPaymentMethodScreenState();
}

class _AddPaymentMethodScreenState extends State<AddPaymentMethodScreen> {
  final TextEditingController numberController = TextEditingController();
  final TextEditingController periodController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  String? errorMessage;

  clearControllers() {
    numberController.clear();
    periodController.clear();
    nameController.clear();
  }

  @override
  void dispose() {
    clearControllers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    var activeKey = context.read<PagesKeyProvider>().activePageKey;
    final provider = context.read<PaymentMethodProvider>();
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: AppColors.appWhite,
        appBar: AppBar(
          title: Text(
            'Kart gosmak',
            style: Fonts().s18w600(ratio),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: AppConstants().setSymPadding(0, 20 * ratio),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(100 * ratio),
                const Row(),
                Text(
                  'KART BELGISI',
                  style: Fonts().s12w400(ratio),
                ),
                AddCartTextField(
                  hintText: 'xxxx xxxx xxxx',
                  controller: numberController,
                ),
                Gap(20 * ratio),
                Text(
                  'KARTYN MOHLETI',
                  style: Fonts().s12w400(ratio),
                ),
                AddCartTextField(
                  hintText: '09/24',
                  controller: periodController,
                ),
                Gap(20 * ratio),
                Text(
                  'ADY WE FAMILIYASY',
                  style: Fonts().s12w400(ratio),
                ),
                AddCartTextField(
                  hintText: 'Mekan Durdyyew',
                  controller: nameController,
                ),
                Text(
                  errorMessage ?? '',
                  style: Fonts()
                      .s14w500(ratio)
                      .copyWith(color: AppColors.errorColor),
                ),
                Gap(100 * ratio),
                CustomButton(
                  isFilled: true,
                  label: 'Kart gos',
                  onTap: () {
                    if (numberController.text.trim().length == 12 &&
                        periodController.text.contains('/') &&
                        nameController.text.trim().length >= 10) {
                      final PaymentMethodModel method = PaymentMethodModel(
                        cartNumber: numberController.text,
                        cartPeriod: periodController.text,
                        ownerName: nameController.text,
                      );
                      provider.addPaymentMethod(method);
                      clearControllers();
                      activeKey.currentState!.pop(context);
                    } else {
                      setState(() {
                        errorMessage = 'Maglumatlary dogry girizin!';
                      });
                    }
                  },
                ),
                Gap(20 * ratio)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
