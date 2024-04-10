import 'package:services_app/pages/orders/components/upload_file_page.dart';
import 'package:services_app/utils/resources.dart';

class CreateOrderPage extends StatelessWidget {
  const CreateOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    var activeKey = context.read<PagesKeyProvider>().activePageKey;
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(55 * ratio),
        child: CustomAppBar(
          activeKey: activeKey,
          title: 'Select type of your issue',
          backgorundColor: AppColors.backgroundColor,
        ),
      ),
      body: Padding(
        padding: AppConstants().setSymPadding(45 * ratio, 20 * ratio),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(),
            Text(
              '1. Kran chalyshmak',
              style: Fonts().s16w400(ratio),
            ),
            Text(
              '2. Turba chalyshmak',
              style: Fonts().s16w400(ratio),
            ),
            Text(
              '3. Lampa chalyshmak',
              style: Fonts().s16w400(ratio),
            ),
            Gap(45 * ratio),
            Text(
              'THE TITLE OF YOUR ISSUE',
              style: Fonts().s12w400(ratio),
            ),
            Gap(2 * ratio),
            Container(
              height: 48 * ratio,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.appWhite,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            Text(
              'You can set the type of your issue manually. Example: (My cooker doesnt work)',
              style: Fonts().s12w400(ratio),
            ),
            Gap(20 * ratio),
            CustomButton(
              isFilled: true,
              label: 'Next',
              onTap: () {
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (context) {
                    Future.delayed(const Duration(seconds: 2), () {
                      RouterHelper().pop(context);
                      activeKey.currentState!
                          .push(RouterHelper().getRouteBuilder(
                        context,
                        const UploadFilePage(),
                      ));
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
