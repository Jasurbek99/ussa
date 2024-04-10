import 'package:services_app/utils/resources.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  bool isLoaderTimeEnd = false;

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    var activeKey = context.read<PagesKeyProvider>().activePageKey;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(55 * ratio),
        child: CustomAppBar(
          activeKey: activeKey,
          backgorundColor: AppColors.appWhite,
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: AppConstants()
                .setHPadding(26 * ratio)
                .copyWith(top: 40 * ratio),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Subscriptions',
                  style: Fonts().s20w500(ratio),
                ),
                Text(
                  AppConstants.dummyText,
                  style: Fonts().s14w400(ratio),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 452 * ratio,
            child: ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: 2,
              itemBuilder: (context, index) {
                return GestureDetector(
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
                            const RegistrationpPage(
                              isLogIn: false,
                            ),
                          ));
                        });
                        return const AlertDialog(
                          content: AnimatedLoader(text: 'Please wait...'),
                        );
                      },
                    );
                  },
                  child: const SubscriptionTile(),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
