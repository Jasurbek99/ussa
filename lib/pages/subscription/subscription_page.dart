import 'package:easy_localization/easy_localization.dart';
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
    var locale = context.locale;
    return Consumer<SubscriptionProvider>(
      builder: (context, provider, child) {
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
                Gap(10 * ratio),
                provider.isDataGetting
                    ? const AnimatedLoader(text: 'Please wait...')
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: provider.subscriptions.length,
                        padding: EdgeInsets.zero,
                        itemBuilder: (context, index) {
                          var subscription = provider.subscriptions[index];
                          return GestureDetector(
                            onTap: () {
                              activeKey.currentState!.push(
                                RouterHelper().getRouteBuilder(
                                  context,
                                  PaymentScreen(
                                    subscriptionId: subscription.id,
                                  ),
                                ),
                              );
                            },
                            child: SubscriptionCard(
                              title: subscription.title[locale.languageCode],
                              description:
                                  subscription.description[locale.languageCode],
                              price: subscription.price.toDouble(),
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
