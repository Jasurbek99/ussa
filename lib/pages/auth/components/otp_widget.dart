import 'package:services_app/pages/auth/components/otp_text_field.dart';
import 'package:services_app/utils/resources.dart';

class OtpVerification extends StatefulWidget {
  const OtpVerification(
      {super.key,
      // required this.keys,
      required this.phoenNumber,
      // required this.durationClose,
      required this.isLogin});
  final String phoenNumber;
  final bool isLogin;

  @override
  State<OtpVerification> createState() => _OtpVerificationState();
}

class _OtpVerificationState extends State<OtpVerification> {
  int focusedIndex = 1;
  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    final provider = context.read<RegistrationProvider>();
    var activeKey = context.read<PagesKeyProvider>().activePageKey;
    return Container(
      height: 500,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      color: AppColors.appWhite,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(
            height: 20,
          ),
          Text(
            "We've sent 6-digit number to the number: \n +993 ${widget.phoenNumber}",
            style: Fonts().s15w600(ratio),
            textAlign: TextAlign.center,
          ),
          const SizedBox(
            height: 22.5,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              OtpTextField(
                controller: provider.firstTxt,
                borderColor: focusedIndex == 1
                    ? AppColors.activeColor
                    : AppColors.appWhite,
                onChanged: (value) {
                  if (value.length == 1) {
                    setState(() {
                      FocusScope.of(context).nextFocus();
                      focusedIndex += 1;
                    });
                  }
                },
              ),
              OtpTextField(
                controller: provider.secondTxt,
                borderColor: focusedIndex == 2
                    ? AppColors.activeColor
                    : AppColors.appWhite,
                onChanged: (value) {
                  if (value.length == 1) {
                    setState(() {
                      FocusScope.of(context).nextFocus();
                      focusedIndex += 1;
                    });
                  } else if (value.isEmpty) {
                    setState(() {
                      FocusScope.of(context).previousFocus();
                      focusedIndex -= 1;
                    });
                  }
                },
              ),
              OtpTextField(
                controller: provider.thirdTxt,
                borderColor: focusedIndex == 3
                    ? AppColors.activeColor
                    : AppColors.appWhite,
                onChanged: (value) {
                  if (value.length == 1) {
                    setState(() {
                      FocusScope.of(context).nextFocus();
                      focusedIndex += 1;
                    });
                  } else if (value.isEmpty) {
                    setState(() {
                      FocusScope.of(context).previousFocus();
                      focusedIndex -= 1;
                    });
                  }
                },
              ),
              OtpTextField(
                controller: provider.fourthTxt,
                borderColor: focusedIndex == 4
                    ? AppColors.activeColor
                    : AppColors.appWhite,
                onChanged: (value) {
                  if (value.length == 1) {
                    setState(() {
                      FocusScope.of(context).nextFocus();
                      focusedIndex += 1;
                    });
                  } else if (value.isEmpty) {
                    setState(() {
                      FocusScope.of(context).previousFocus();
                      focusedIndex -= 1;
                    });
                  }
                },
              ),
              OtpTextField(
                controller: provider.fifthTxt,
                borderColor: focusedIndex == 5
                    ? AppColors.activeColor
                    : AppColors.appWhite,
                onChanged: (value) {
                  if (value.length == 1) {
                    setState(() {
                      FocusScope.of(context).nextFocus();
                      focusedIndex += 1;
                    });
                  } else if (value.isEmpty) {
                    setState(() {
                      FocusScope.of(context).previousFocus();
                      focusedIndex -= 1;
                    });
                  }
                },
              ),
              OtpTextField(
                controller: provider.sixthTxt,
                borderColor: focusedIndex == 6
                    ? AppColors.activeColor
                    : AppColors.appWhite,
                onChanged: (value) {
                  if (value.isEmpty) {
                    setState(() {
                      FocusScope.of(context).previousFocus();
                      focusedIndex -= 1;
                    });
                  }
                },
              ),
            ],
          ),
          const SizedBox(
            height: 145,
          ),
          CustomButton(
            isFilled: true,
            label: 'Dowam et',
            onTap: () {
              int otp = provider.allTxtController();
              if (otp != 0) {
                provider.verifyNumber(otp).then(
                  (value) {
                    activeKey.currentState!.pop();
                    activeKey.currentState!.pop();
                  },
                );
              }
            },
          ),
          // InkWell(
          //   onTap: () {
          //     // if (state.allTxtController() != 0) {
          //     // } else {
          //     //   return;
          //     // }
          //   },
          //   overlayColor: const MaterialStatePropertyAll(Colors.transparent),
          //   child: Container(
          //     decoration: BoxDecoration(
          //         borderRadius: BorderRadius.circular(10),
          //         color: AppColors.activeColor),
          //     height: 52.5,
          //     width: double.infinity,
          //     child: Center(
          //       child: Text(
          //         "Получить подтверждение",
          //         style: Fonts()
          //             .s12w500(ratio)
          //             .copyWith(color: AppColors.appWhite),
          //       ),
          //       // BlocBuilder<TokensCubit, TokensState>(
          //       //   builder: (context, state) => state.maybeWhen(
          //       //     orElse: () => Text(
          //       //       "Получить подтверждение",
          //       //       style: ConstantMap.instance.smallTextWhite
          //       //           .copyWith(color: SchemeColor.whiteText),
          //       //     ),
          //       //     loading: () => const Center(
          //       //         child: SizedBox(
          //       //             height: 25,
          //       //             width: 25,
          //       //             child: CircularProgressIndicator.adaptive())),
          //       //   ),
          //       // ),
          //     ),
          //   ),
          // ),
          // const SizedBox(
          //   height: 15,
          // ),
          // InkWell(
          //   onTap: () {
          //     // var next = context.read<AuthFunctionsCubit>();
          //     // state.resetTimer();
          //     // context
          //     //     .read<VerifyKeyCubit>()
          //     //     .getVerifyKeyLogin(next.phoneNumberController.text);
          //   },
          //   overlayColor: const MaterialStatePropertyAll(Colors.transparent),
          //   child: Container(
          //     decoration: BoxDecoration(
          //         borderRadius: BorderRadius.circular(10),
          //         color: AppColors.inactiveColor),
          //     height: 52.5,
          //     width: double.infinity,
          //     child: Center(
          //       child: Text(
          //         "Введите пароль",
          //         style: Fonts()
          //             .s12w500(ratio)
          //             .copyWith(color: AppColors.appWhite),
          //       ),
          //     ),
          //   ),
          // ),
          // const SizedBox(
          //   height: 10,
          // ),
        ],
      ),
    );
  }
}
