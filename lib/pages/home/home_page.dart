import 'package:services_app/pages/orders/components/time_settings_page.dart';
import 'package:services_app/pages/subscription/subscription_page.dart';
import 'package:services_app/utils/resources.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with AutomaticKeepAliveClientMixin<HomePage> {
  @override
  bool get wantKeepAlive => true;

  final PageController pageController = PageController();
  // final List<String> serviceImageAssets = [
  //   'assets/images/water_service.png',
  //   'assets/images/wall_service.png',
  //   'assets/images/electric_service.png',
  //   'assets/images/wood_service.png',
  // ];
  // final List<String> serviceLabels = [
  //   'Water',
  //   'Wall',
  //   'Electric',
  //   'Wood',
  // ];

  @override
  void initState() {
    super.initState();
    getServices();
    Provider.of<PagesKeyProvider>(context, listen: false)
        .setActiveKeyInitialValue();
  }

  getServices() async {
    Provider.of<ServiceProvider>(context, listen: false).getServices();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final ratio = AppConstants().getRatio(context);
    var activeKey = context.read<PagesKeyProvider>().activePageKey;

    return Consumer<ServiceProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          backgroundColor: AppColors.appWhite,
          appBar: AppBar(
            backgroundColor: AppColors.appWhite,
            elevation: 1,
          ),
          body: provider.isServicesGetting
              ? const Center(
                  child: AnimatedLoader(text: 'Please wait...'),
                )
              : SingleChildScrollView(
                  child: Padding(
                    padding: AppConstants().setHPadding(20 * ratio),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Gap(40 * ratio),
                        Text(
                          'Select the service you need',
                          style: Fonts().s20w600(ratio),
                        ),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: provider.services.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.656 * ratio,
                          ),
                          itemBuilder: (context, index) {
                            var subscriptionProvider =
                                Provider.of<SubscriptionProvider>(context);
                            var authProvider =
                                Provider.of<RegistrationProvider>(context);
                            return ServiceCard(
                              imageAsset: provider.services[index].imagePath !=
                                      null
                                  ? '${AppConstants.hostAPI}/${provider.services[index].imagePath}'
                                  : AppConstants.testImageAsset,
                              title: provider.services[index].title,
                              onTap: () {
                                print(
                                    subscriptionProvider.isSubscriptionBougth);
                                if (!subscriptionProvider
                                    .isSubscriptionBougth) {
                                  activeKey.currentState!.push(
                                    RouterHelper().getRouteBuilder(
                                      context,
                                      const SubscriptionPage(),
                                    ),
                                  );
                                } else if (!authProvider.isLoggedIn) {
                                  activeKey.currentState!.push(
                                    RouterHelper().getRouteBuilder(
                                      context,
                                      const RegistrationpPage(
                                        isLogIn: false,
                                      ),
                                    ),
                                  );
                                } else {
                                  activeKey.currentState!.push(
                                    RouterHelper().getRouteBuilder(
                                      context,
                                      const TimeSettingPage(),
                                    ),
                                  );
                                }
                                // openGuestDialog(ratio);
                                // var activeKey =
                                //     Provider.of<PagesKeyProvider>(context, listen: false)
                                //         .activePageKey;
                                // activeKey.currentState!.push(
                                //   RouterHelper().getRouteBuilder(
                                //     context,
                                //     const TestPage(),
                                //   ),
                                // );
                              },
                            );
                          },
                        ),
                        // CustomButton(
                        //   isFilled: true,
                        //   label: 'Subscriptions',
                        //   onTap: () {
                        //     activeKey.currentState!.push(
                        //       RouterHelper().getRouteBuilder(
                        //         context,
                        //         const SubscriptionPage(),
                        //       ),
                        //     );
                        //   },
                        // )
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }
}
