import 'package:services_app/utils/resources.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage>
    with TickerProviderStateMixin, AutomaticKeepAliveClientMixin<OrdersPage> {
  @override
  bool get wantKeepAlive => true;

  // final PageController pageController = PageController();
  late final TabController tabController;
  int index = 0;

  @override
  void initState() {
    tabController = TabController(length: 3, vsync: this);
    super.initState();
    getOrders();
  }

  getOrders() async {
    Provider.of<OrderProvider>(context, listen: false).getOrders();
  }

  @override
  void dispose() {
    super.dispose();
    tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final ratio = AppConstants().getRatio(context);
    return Scaffold(
      backgroundColor: AppColors.orderBackground,
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.orders),
        backgroundColor: AppColors.appWhite,
        surfaceTintColor: Colors.transparent,
        bottom: TabBar(
          controller: tabController,
          onTap: (value) => setState(() {
            index = value;
          }),
          labelStyle: Fonts().s13w500(ratio).copyWith(
                color: AppColors.activeColor,
              ),
          unselectedLabelStyle: Fonts().s13w500(ratio).copyWith(
                color: AppColors.inactiveColor,
              ),
          indicatorSize: TabBarIndicatorSize.label,
          indicatorWeight: 3,
          indicatorColor: AppColors.activeColor,
          tabs: [
            Tab(
              text: AppLocalizations.of(context)!.upcoming,
            ),
            Tab(
              text: AppLocalizations.of(context)!.completed,
            ),
            Tab(
              text: AppLocalizations.of(context)!.declined,
            ),
          ],
        ),
      ),
      body: [
        const UpcomingOrdersPage(),
        const CompletedOrdersPage(),
        const DeclinedOrdersPage(),
      ][index],
    );
  }
}
