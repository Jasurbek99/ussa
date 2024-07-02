import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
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
  bool _isButtonEnabled = false;
  bool _isCardNumberValid = false;
  bool _isExpiryDateValid = false;
  bool _isCvvValid = false;
  bool _isCardHolderNameValid = false;
  final List<String> bankTypes = ['Halk Bank', 'Senagat Bank', 'Beylekiler'];
  String? selectedBank;

  @override
  void initState() {
    super.initState();
  }

  void _validateForm() {
    setState(() {
      _isButtonEnabled = _isCardNumberValid &&
          _isExpiryDateValid &&
          _isCvvValid &&
          _isCardHolderNameValid &&
          selectedBank != null;
      if (_isButtonEnabled) {
        errorMessage = null;
      }
    });
    log(_isButtonEnabled.toString());
  }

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
            AppLocalizations.of(context)!.toAddCard,
            style: Fonts().s18w600(ratio),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: AppConstants().setSymPadding(0, 20 * ratio),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(20 * ratio),
                Text(
                  'KART GORNUSHINI SAYLAN',
                  style: Fonts().s12w400(ratio),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: bankTypes.map((bank) {
                    return ChoiceChip(
                      label: SizedBox(
                        width: 85 * ratio,
                        child: Text(
                          bank,
                          style: TextStyle(
                            color: selectedBank == bank
                                ? AppColors.appWhite
                                : null,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      selected: selectedBank == bank,
                      onSelected: (bool selected) {
                        setState(() {
                          selectedBank = bank;
                          _validateForm();
                        });
                      },
                      labelPadding: AppConstants().setVPadding(4 * ratio),
                      backgroundColor: AppColors.appWhite,
                      checkmarkColor: AppColors.appWhite,
                      showCheckmark: false,
                      selectedColor: AppColors.activeColor.withOpacity(.9),
                    );
                  }).toList(),
                ),
                Form(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Gap(20 * ratio),
                      Text(
                        'KART BELGISI',
                        style: Fonts().s12w400(ratio),
                      ),
                      Gap(6 * ratio),
                      AddCartTextField(
                        hintText: 'xxxx xxxx xxxx xxxx',
                        controller: numberController,
                        textInputAction: TextInputAction.next,
                        keyboardType: TextInputType.number,
                        inputformatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(16),
                          CardNumberInputFormatter(),
                        ],
                        onChanged: (value) {
                          if (value.isNotEmpty &&
                              value.replaceAll(' ', '').length == 16 &&
                              RegExp(r'^[0-9]+$')
                                  .hasMatch(value.replaceAll(' ', ''))) {
                            setState(() {
                              _isCardNumberValid = true;
                              _validateForm();
                            });
                          }
                        },
                        onFieldSubmitted: (value) {
                          if (value.isNotEmpty &&
                              value.replaceAll(' ', '').length == 16 &&
                              RegExp(r'^[0-9]+$')
                                  .hasMatch(value.replaceAll(' ', ''))) {
                            setState(() {
                              _isCardNumberValid = true;
                              _validateForm();
                            });
                          } else {
                            setState(() {
                              errorMessage =
                                  "Please give correct information for the card!";
                            });
                          }
                        },
                      ),
                      Gap(20 * ratio),
                      Text(
                        'KARTYN MOHLETI',
                        style: Fonts().s12w400(ratio),
                      ),
                      Gap(6 * ratio),
                      AddCartTextField(
                        hintText: 'MM/YY',
                        controller: periodController,
                        textInputAction: TextInputAction.next,
                        keyboardType: TextInputType.number,
                        inputformatters: [
                          LengthLimitingTextInputFormatter(5),
                          CardDateInputFormatter(),
                        ],
                        onChanged: (value) {
                          if (value.isNotEmpty &&
                              RegExp(r'^\d{2}/\d{2}$').hasMatch(value)) {
                            setState(() {
                              _isExpiryDateValid = true;
                              _validateForm();
                            });
                          }
                        },
                        onFieldSubmitted: (value) {
                          if (value.isNotEmpty &&
                              RegExp(r'^\d{2}/\d{2}$').hasMatch(value)) {
                            setState(() {
                              _isExpiryDateValid = true;
                              _validateForm();
                            });
                          } else {
                            setState(() {
                              errorMessage =
                                  "Please give correct information for the card!";
                            });
                          }
                        },
                      ),
                      Gap(20 * ratio),
                      Text(
                        'CVC',
                        style: Fonts().s12w400(ratio),
                      ),
                      Gap(6 * ratio),
                      AddCartTextField(
                        hintText: '911',
                        controller: cvcController,
                        textInputAction: TextInputAction.next,
                        keyboardType: TextInputType.number,
                        inputformatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(3),
                        ],
                        onChanged: (value) {
                          if (value.trim().length == 3) {
                            setState(() {
                              _isCvvValid = true;
                              _validateForm();
                            });
                          }
                        },
                        onFieldSubmitted: (value) {
                          if (value.trim().length == 3) {
                            setState(() {
                              _isCvvValid = true;
                              _validateForm();
                            });
                          } else {
                            setState(() {
                              errorMessage =
                                  "Please give correct information for the card!";
                            });
                          }
                        },
                      ),
                      Gap(20 * ratio),
                      Text(
                        'ADY WE FAMILIYASY',
                        style: Fonts().s12w400(ratio),
                      ),
                      Gap(6 * ratio),
                      AddCartTextField(
                        hintText: 'Aman Amanow',
                        controller: nameController,
                        textInputAction: TextInputAction.done,
                        keyboardType: TextInputType.name,
                        inputformatters: [
                          UppercaseInputFormatter(),
                        ],
                        onChanged: (value) {
                          if (value.isNotEmpty && value.trim().length > 9) {
                            setState(() {
                              _isCardHolderNameValid = true;
                              _validateForm();
                            });
                          }
                        },
                        onFieldSubmitted: (value) {
                          if (value.isNotEmpty && value.trim().length > 9) {
                            setState(() {
                              _isCardHolderNameValid = true;
                              _validateForm();
                            });
                          } else {
                            setState(() {
                              errorMessage =
                                  "Please give correct information for the card!";
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ),
                Text(
                  errorMessage ?? '',
                  style: Fonts()
                      .s14w500(ratio)
                      .copyWith(color: AppColors.errorColor),
                ),
                Gap(40 * ratio),
                CustomButton(
                  isFilled: true,
                  label: AppLocalizations.of(context)!.addCard,
                  onTap: () {
                    final PaymentMethodModel method = PaymentMethodModel(
                      bankType: selectedBank!,
                      cardNumber: numberController.text,
                      expiryDate: periodController.text,
                      cvcNumber: cvcController.text,
                      holderName: nameController.text,
                    );
                    provider.savePaymentCardDetails(method);
                    clearControllers();
                    activeKey.currentState!.pop(context);
                  },
                  canTap: _isButtonEnabled,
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
