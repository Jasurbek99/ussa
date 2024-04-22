import 'package:services_app/pages/orders/components/order_details_card.dart';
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
    super.initState();
    tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final ratio = AppConstants().getRatio(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Orders'),
        bottom: TabBar(
          controller: tabController,
          onTap: (value) => setState(() {
            index = value;
          }),
          labelStyle: Fonts().s14w500(ratio).copyWith(
                color: AppColors.activeColor,
              ),
          unselectedLabelStyle: Fonts().s14w500(ratio).copyWith(
                color: AppColors.inactiveColor,
              ),
          indicatorSize: TabBarIndicatorSize.label,
          indicatorWeight: 3,
          indicatorColor: AppColors.activeColor,
          tabs: const [
            Tab(
              text: 'Upcoming',
            ),
            Tab(
              text: 'Done',
            ),
            Tab(
              text: 'Declined',
            ),
          ],
        ),
      ),
      body: [
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: Column(
            children: [OrderDetailsCard()],
          ),
        ),
        const Center(
          child: Text('Orders Page'),
        ),
        const Center(
          child: Text('Orders Page'),
        ),
      ][index],
    );
  }
}
