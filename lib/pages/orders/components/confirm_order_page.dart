import 'package:services_app/pages/home/home_page.dart';
import 'package:services_app/pages/orders/components/order_details_card.dart';
import 'package:services_app/styles/fonts.dart';
import 'package:services_app/utils/resources.dart';

class ConfirmOrderPage extends StatelessWidget {
  const ConfirmOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    var activeKey = context.read<PagesKeyProvider>().activePageKey;
    return Scaffold(
      backgroundColor: AppColors.appWhite,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(55 * ratio),
        child: CustomAppBar(
          activeKey: activeKey,
          backgorundColor: AppColors.appWhite,
          title: 'Confirm Order',
        ),
      ),
      body: Padding(
        padding: AppConstants().setHPadding(20 * ratio),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const OrderDetailsCard(),
            Gap(20 * ratio),
            Text(
              'Key Word',
              style: Fonts().s14w400(ratio),
            ),
            Gap(7 * ratio),
            Container(
              height: 48 * ratio,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10 * ratio),
                color: AppColors.smsCodeContainer,
                boxShadow: [
                  BoxShadow(
                      spreadRadius: 0,
                      blurRadius: 1.3,
                      offset: const Offset(0, 0),
                      color: AppColors.appBlack.withOpacity(0.25)),
                ],
              ),
              child: Padding(
                padding: AppConstants()
                    .setVPadding(15 * ratio)
                    .copyWith(left: 20 * ratio),
                child: Text(
                  "'Computer'",
                  style: Fonts()
                      .s15w400(ratio)
                      .copyWith(color: AppColors.helperText),
                ),
              ),
            ),
            Text(
              AppConstants.dummyText,
              style:
                  Fonts().s12w400(ratio).copyWith(color: AppColors.helperText),
            ),
            Gap(30 * ratio),
            CustomButton(
              isFilled: true,
              label: 'Confirm Order',
              onTap: () {
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (context) {
                    Future.delayed(const Duration(seconds: 1), () {
                      RouterHelper().pop(context);
                      activeKey.currentState!.pushAndRemoveUntil(
                          RouterHelper()
                              .getRouteBuilder(context, const HomePage()),
                          (route) => false);
                    });
                    return const AlertDialog(
                      content: AnimatedLoader(text: 'Please wait...'),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
