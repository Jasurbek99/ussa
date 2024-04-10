import 'package:services_app/utils/resources.dart';

class SmsConfirmation extends StatefulWidget {
  const SmsConfirmation({super.key});

  @override
  State<SmsConfirmation> createState() => _SmsConfirmationState();
}

class _SmsConfirmationState extends State<SmsConfirmation> {
  int activeIndex = 0;
  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Scaffold(
      backgroundColor: AppColors.appWhite,
      appBar: AppBar(
        backgroundColor: AppColors.appWhite,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            RouterHelper().pop(context);
          },
        ),
        title: Text(
          'Password',
          style: Fonts().s16w600(ratio),
        ),
        centerTitle: false,
      ),
      body: Padding(
        padding: AppConstants().setHPadding(20 * ratio),
        child: Column(
          children: [
            Gap(120 * ratio),
            SizedBox(
              width: 200 * ratio,
              child: Text(
                'We\'ve sent sms code to the phone number: \n +993******04',
                style: Fonts().s14w400(ratio),
                textAlign: TextAlign.center,
              ),
            ),
            Gap(40 * ratio),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(
                4,
                (index) => GestureDetector(
                  onTap: () {
                    setState(() {
                      activeIndex = index;
                    });
                  },
                  child: Container(
                    width: 68 * ratio,
                    height: 54 * ratio,
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: activeIndex == index
                              ? AppColors.activeColor
                              : AppColors.greyBorder),
                      borderRadius: BorderRadius.circular(10 * ratio),
                      color: activeIndex == index
                          ? AppColors.activeColor.withOpacity(0.2)
                          : AppColors.smsCodeContainer,
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
