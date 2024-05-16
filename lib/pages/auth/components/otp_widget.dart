import 'package:services_app/pages/auth/components/otp_text_field.dart';
import 'package:services_app/utils/resources.dart';

class OtpVerification extends StatefulWidget {
  const OtpVerification({
    super.key,
    required this.phoenNumber,
    this.subscriptionId = 1,
    this.mdId = '',
    required this.isAuth,
  });
  final String phoenNumber;
  final int subscriptionId;
  final String mdId;
  final bool isAuth;

  @override
  State<OtpVerification> createState() => _OtpVerificationState();
}

class _OtpVerificationState extends State<OtpVerification> {
  int focusedIndex = 1;
  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    final provider = context.read<AuthProvider>();
    final subscriptionProvider = Provider.of<SubscriptionProvider>(context);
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
            widget.isAuth
                ? "We've sent 6-digit number to your number"
                : "We've sent 5-digit number to your number",
            style: Fonts().s15w600(ratio),
            textAlign: TextAlign.center,
          ),
          const SizedBox(
            height: 22.5,
          ),
          widget.isAuth
              ? getAuthOtpField(provider, context)
              : getPaymentOtpField(provider, context),
          const SizedBox(
            height: 145,
          ),
          CustomButton(
            isFilled: true,
            label: LocaleKeys.toContinue.tr(),
            onTap: () {
              int otp = provider.allTxtController(widget.isAuth);
              if (otp != 0) {
                if (widget.isAuth) {
                  provider.verifyNumber(otp).then(
                    (value) {
                      activeKey.currentState!.pop();
                      activeKey.currentState!.pop();
                    },
                  );
                } else {
                  subscriptionProvider
                      .verifySubscription(
                          widget.subscriptionId, widget.mdId, otp)
                      .then((response) {
                    if (response != null) {
                      if (response.statusCode == 200) {
                        activeKey.currentState!.pop();
                        activeKey.currentState!.pop();
                      }
                    }
                  });
                }
              }
            },
            canTap: true,
          ),
        ],
      ),
    );
  }

  Row getAuthOtpField(AuthProvider provider, BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        OtpTextField(
          controller: provider.firstTxt,
          borderColor:
              focusedIndex == 1 ? AppColors.activeColor : AppColors.appWhite,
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
          borderColor:
              focusedIndex == 2 ? AppColors.activeColor : AppColors.appWhite,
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
          borderColor:
              focusedIndex == 3 ? AppColors.activeColor : AppColors.appWhite,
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
          borderColor:
              focusedIndex == 4 ? AppColors.activeColor : AppColors.appWhite,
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
          borderColor:
              focusedIndex == 5 ? AppColors.activeColor : AppColors.appWhite,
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
          controller: widget.isAuth ? provider.sixthTxt : provider.fifthTxt,
          borderColor: (widget.isAuth && focusedIndex == 6) ||
                  (!widget.isAuth && focusedIndex == 5)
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
    );
  }

  Row getPaymentOtpField(AuthProvider provider, BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        OtpTextField(
          controller: provider.firstTxt,
          borderColor:
              focusedIndex == 1 ? AppColors.activeColor : AppColors.appWhite,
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
          borderColor:
              focusedIndex == 2 ? AppColors.activeColor : AppColors.appWhite,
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
          borderColor:
              focusedIndex == 3 ? AppColors.activeColor : AppColors.appWhite,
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
          borderColor:
              focusedIndex == 4 ? AppColors.activeColor : AppColors.appWhite,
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
          borderColor:
              focusedIndex == 5 ? AppColors.activeColor : AppColors.appWhite,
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
    );
  }
}
