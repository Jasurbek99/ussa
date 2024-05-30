import 'package:services_app/pages/orders/components/order_details_card.dart';
import 'package:services_app/utils/resources.dart';

class UpcomingOrdersPage extends StatefulWidget {
  const UpcomingOrdersPage({super.key});

  @override
  State<UpcomingOrdersPage> createState() => _UpcomingOrdersPageState();
}

class _UpcomingOrdersPageState extends State<UpcomingOrdersPage> {
  @override
  void initState() {
    getOrders();
    super.initState();
  }

  getOrders() async {
    Provider.of<OrderProvider>(context, listen: false).getOrders();
  }

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Consumer<OrderProvider>(
      builder: (context, provider, child) {
        return ListView.builder(
          itemCount: provider.upcoming.length,
          itemBuilder: (context, index) {
            var order = provider.upcoming[index];
            return Padding(
              padding: EdgeInsets.all(12 * ratio),
              child: OrderDetailsCard(
                order: order,
                isUpcoming: true,
                provider: provider,
              ),
            );
          },
        );
      },
    );
  }
}
