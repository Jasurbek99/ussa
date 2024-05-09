import 'package:services_app/utils/resources.dart';

class AddPaymentMethodScreen extends StatefulWidget {
  const AddPaymentMethodScreen({super.key});

  @override
  State<AddPaymentMethodScreen> createState() => _AddPaymentMethodScreenState();
}

class _AddPaymentMethodScreenState extends State<AddPaymentMethodScreen> {
  final TextEditingController numberController = TextEditingController();
  final TextEditingController periodController = TextEditingController();
  final TextEditingController cvcController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  String? errorMessage;

  clearControllers() {
    numberController.clear();
    periodController.clear();
    cvcController.clear();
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
          backgroundColor: AppColors.appWhite,
          elevation: 0,
          title: Text(
            LocaleKeys.toAddCard.tr(),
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
                  hintText: 'xxxx xxxx xxxx xxxx',
                  controller: numberController,
                  keyboardType: TextInputType.number,
                  inputformatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(16),
                    CardNumberInputFormatter(),
                  ],
                ),
                Gap(20 * ratio),
                Text(
                  'KARTYN MOHLETI',
                  style: Fonts().s12w400(ratio),
                ),
                AddCartTextField(
                  hintText: '09/24',
                  controller: periodController,
                  keyboardType: TextInputType.number,
                  inputformatters: [
                    LengthLimitingTextInputFormatter(5),
                    CardDateInputFormatter(),
                  ],
                ),
                Gap(20 * ratio),
                Text(
                  'CVC',
                  style: Fonts().s12w400(ratio),
                ),
                AddCartTextField(
                  hintText: '911',
                  controller: cvcController,
                  keyboardType: TextInputType.number,
                  inputformatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(3),
                  ],
                ),
                Gap(20 * ratio),
                Text(
                  'ADY WE FAMILIYASY',
                  style: Fonts().s12w400(ratio),
                ),
                AddCartTextField(
                  hintText: 'Mekan Durdyyew',
                  controller: nameController,
                  keyboardType: TextInputType.name,
                  inputformatters: [
                    UppercaseInputFormatter(),
                  ],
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
                  label: LocaleKeys.addCard.tr(),
                  onTap: () {
                    final PaymentMethodModel method = PaymentMethodModel(
                      cardNumber: numberController.text,
                      expiryDate: periodController.text,
                      cvcNumber: cvcController.text,
                      holderName: nameController.text,
                    );
                    provider.savePaymentCardDetails(method);
                    clearControllers();
                    activeKey.currentState!.pop(context);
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
