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
  void initState() {
    super.initState();
    getData();
  }

  getData() async {
    Provider.of<SubscriptionProvider>(context, listen: false)
        .getSubscriptions();
  }

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    var activeKey = context.read<PagesKeyProvider>().activePageKey;
    var langCode = context.locale.languageCode == 'tr'
        ? 'tk'
        : context.locale.languageCode;
    return Consumer2<SubscriptionProvider, AuthProvider>(
      builder: (context, subProvider, authProvider, child) {
        return Scaffold(
          backgroundColor: AppColors.appWhite,
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(55 * ratio),
            child: CustomAppBar(
              activeKey: activeKey,
              backgorundColor: AppColors.appWhite,
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: AppConstants()
                      .setHPadding(26 * ratio)
                      .copyWith(top: 20 * ratio),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        LocaleKeys.subscriptions.tr(),
                        style: Fonts().s20w500(ratio),
                      ),
                      Text(
                        AppConstants.dummyText,
                        style: Fonts().s14w400(ratio),
                      ),
                    ],
                  ),
                ),
                Gap(10 * ratio),
                subProvider.isDataGetting
                    ? AnimatedLoader(text: LocaleKeys.onProcess.tr())
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: subProvider.subscriptions.length,
                        padding: EdgeInsets.zero,
                        itemBuilder: (context, index) {
                          var subscription = subProvider.subscriptions[index];
                          return GestureDetector(
                            onTap: () {
                              if (authProvider.isLoggedIn != true) {
                                activeKey.currentState!.push(
                                  RouterHelper().getRouteBuilder(
                                    context,
                                    const AuthPage(isLogIn: false),
                                  ),
                                );
                              } else if (authProvider
                                      .selfDetails!.subscription ==
                                  null) {
                                activeKey.currentState!.push(
                                  RouterHelper().getRouteBuilder(
                                    context,
                                    PaymentScreen(
                                      subscriptionId: subscription.id,
                                    ),
                                  ),
                                );
                              } else {
                                Fluttertoast.showToast(
                                  msg: 'You are already subscribed!',
                                  fontSize: 14,
                                );
                              }
                            },
                            child: SubscriptionCard(
                              title: subscription.title[langCode],
                              description: subscription.description[langCode],
                              price: subscription.price.toDouble(),
                              subscription: subscription,
                            ),
                          );
                        },
                      ),
                Gap(10 * ratio)
              ],
            ),
          ),
        );
      },
    );
  }
}
