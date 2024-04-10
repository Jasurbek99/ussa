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

  openGuestDialog(double ratio) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        icon: SizedBox(
          width: 56 * ratio,
          height: 45 * ratio,
          child: Image.asset('assets/icons/logo.png'),
        ),
        title: Text(
          'Personal subscription',
          style: Fonts().s14w700(ratio).copyWith(
                color: AppColors.activeColor,
              ),
        ),
        content: GuestDialogContent(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final ratio = AppConstants().getRatio(context);
    return Consumer<ServiceProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          backgroundColor: AppColors.appWhite,
          appBar: AppBar(
            backgroundColor: AppColors.appWhite,
            elevation: 1,
            actions: [
              Padding(
                padding: AppConstants().setRightPadding(10 * ratio),
                child: CircleAvatar(
                  radius: 25 * ratio,
                  child: const Icon(Icons.person),
                ),
              )
            ],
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
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.85,
                          ),
                          itemBuilder: (context, index) {
                            return ServiceCard(
                              imageAsset: provider.services[index].imagePath !=
                                      null
                                  ? '${AppConstants.hostAPI}/${provider.services[index].imagePath}'
                                  : AppConstants.testImageAsset,
                              title: provider.services[index].title,
                              onTap: () {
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
                        )
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }
}
