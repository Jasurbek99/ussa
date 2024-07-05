import 'package:services_app/pages/home/components/sub_services_page.dart';
import 'package:services_app/utils/resources.dart';

import '../../providers/settings_provider.dart';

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

  @override
  void initState() {
    // Provider.of<PagesKeyProvider>(context, listen: false)
    //     .setActiveKeyInitialValue();
    super.initState();
    getServices();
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
    final authProvider = context.read<AuthProvider>();
    var langCode = Provider.of<SettingsProvider>(context).localeCode == 'tr'
        ? 'tk'
        : Provider.of<SettingsProvider>(context).localeCode;
    return Consumer<ServiceProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          backgroundColor: AppColors.appWhite,
          appBar: AppBar(
            backgroundColor: AppColors.appWhite,
            elevation: 0,
          ),
          body: provider.isServicesGetting
              ? Center(
                  child: AnimatedLoader(
                      text: AppLocalizations.of(context)!.onProcess),
                )
              : SingleChildScrollView(
                  child: Padding(
                    padding: AppConstants().setHPadding(20 * ratio),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Gap(20 * ratio),
                        Text(
                          AppLocalizations.of(context)!.chooseService,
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
                            var service = provider.services[index];
                            return ServiceCard(
                              imageAsset: service.imagePath != null
                                  ? '${AppConstants.hostAPI}${service.imagePath}'
                                  : AppConstants.testImageAsset,
                              title: service.title[langCode],
                              onTap: () {
                                log("pressed");
                                if (authProvider.isLoggedIn == null) {
                                  Navigator.of(context, rootNavigator: true)
                                      .push(
                                    RouterHelper().getRouteBuilder(
                                      context,
                                      const AuthPage(
                                        isLogIn: false,
                                      ),
                                    ),
                                  );
                                } else if (authProvider.isSubscribed != true) {
                                  Navigator.of(context, rootNavigator: true)
                                      .push(
                                    RouterHelper().getRouteBuilder(
                                      context,
                                      const SubscriptionPage(),
                                    ),
                                  );
                                } else if (service.children == null ||
                                    service.children!.isEmpty) {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => CreateOrderPage(
                                          serviceIds: [service.id],
                                        ),
                                      ));
                                  // Navigator.of(context, rootNavigator: true)
                                  //     .push(
                                  //   RouterHelper().getRouteBuilder(
                                  //     context,
                                  //     CreateOrderPage(
                                  //       serviceIds: [service.id],
                                  //     ),
                                  //   ),
                                  // );
                                } else {
                                  Navigator.of(context, rootNavigator: true)
                                      .push(
                                    RouterHelper().getRouteBuilder(
                                      context,
                                      SubServicesPage(
                                        subServices: service.children!,
                                        parentId: service.id,
                                      ),
                                    ),
                                  );
                                }
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }
}
