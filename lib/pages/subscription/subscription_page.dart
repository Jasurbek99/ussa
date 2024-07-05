import 'package:services_app/utils/resources.dart';

import '../../providers/settings_provider.dart';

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
    var langCode =
        Provider.of<SettingsProvider>(context, listen: false).localeCode == 'tr'
            ? 'tk'
            : Provider.of<SettingsProvider>(context, listen: false).localeCode;
    return Consumer2<SubscriptionProvider, AuthProvider>(
      builder: (context, subProvider, authProvider, child) {
        return Scaffold(
          backgroundColor: AppColors.appWhite,
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(55 * ratio),
            child: CustomAppBar(
              activeKey: activeKey,
              backgorundColor: AppColors.appWhite,
              title: AppLocalizations.of(context)!.subscriptions,
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                // Column(
                //   mainAxisSize: MainAxisSize.min,
                //   crossAxisAlignment: CrossAxisAlignment.start,
                //   children: [
                //     Text(
                //       AppLocalizations.of(context)!.subscriptions,
                //       style: Fonts().s20w500(ratio),
                //     ),
                //   ],
                // ),
                Gap(10 * ratio),
                subProvider.isDataGetting
                    ? AnimatedLoader(
                        text: AppLocalizations.of(context)!.onProcess)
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
                                  msg: AppLocalizations.of(context)!.hasSubs,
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
