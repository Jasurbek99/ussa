import 'package:services_app/pages/orders/components/time_settings_page.dart';
import 'package:services_app/utils/resources.dart';

class UploadFilePage extends StatelessWidget {
  const UploadFilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    var activeKey = context.read<PagesKeyProvider>().activePageKey;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(55 * ratio),
        child: CustomAppBar(
          activeKey: activeKey,
          backgorundColor: AppColors.backgroundColor,
          title: 'Upload image or video',
        ),
      ),
      body: Padding(
        padding: AppConstants().setHPadding(17 * ratio),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(),
            Container(
              height: 310 * ratio,
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.activeColor),
                borderRadius: BorderRadius.circular(13),
              ),
              child: Padding(
                padding: AppConstants().setSymPadding(24 * ratio, 24 * ratio),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Upload here',
                          style: Fonts().s16w500(ratio),
                        ),
                        Icon(
                          Icons.remove_circle,
                          color: AppColors.inactiveColor,
                          size: 24 * ratio,
                        ),
                      ],
                    ),
                    Gap(20 * ratio),
                    Container(
                      width: double.infinity,
                      height: 210 * ratio,
                      decoration: BoxDecoration(
                        border: Border.all(style: BorderStyle.solid),
                        borderRadius: BorderRadius.circular(12 * ratio),
                      ),
                      child: Stack(
                        children: [
                          const Center(
                            child: Icon(
                              Icons.upload_file,
                              size: 24,
                              color: AppColors.activeColor,
                            ),
                          ),
                          Positioned(
                            top: 118 * ratio,
                            left: 15 * ratio,
                            right: 15 * ratio,
                            child: SizedBox(
                              child: Text(
                                AppConstants.dummyText.substring(0, 38),
                                textAlign: TextAlign.center,
                                style: Fonts().s14w400(ratio),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            Gap(10 * ratio),
            Row(
              children: [
                const Expanded(
                  child: Divider(
                    height: 5,
                  ),
                ),
                Padding(
                  padding: AppConstants().setHPadding(10 * ratio),
                  child: const Text('or'),
                ),
                const Expanded(
                  child: Divider(
                    height: 5,
                  ),
                ),
              ],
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
                    Future.delayed(const Duration(seconds: 1), () {
                      RouterHelper().pop(context);
                      activeKey.currentState!
                          .push(RouterHelper().getRouteBuilder(
                        context,
                        const TimeSettingPage(),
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
