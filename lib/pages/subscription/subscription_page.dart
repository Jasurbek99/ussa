import 'package:services_app/pages/subscription/components/subscription_tile.dart';
import 'package:services_app/providers/subscription_provider.dart';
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
    return Consumer<SubscriptionProvider>(
      builder: (context, provider, child) {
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
                height: 252 * ratio,
                child: ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemCount: provider.subscriptions.length,
                  itemBuilder: (context, index) {
                    var subscription = provider.subscriptions[index];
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
                      child: SubscriptionTile(
                        title: subscription.title,
                        description: subscription.description,
                        price: subscription.price.toDouble(),
                      ),
                    );
                  },
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
