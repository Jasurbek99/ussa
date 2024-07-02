import 'package:services_app/pages/orders/components/order_details_card.dart';
import 'package:services_app/utils/resources.dart';

class DeclinedOrdersPage extends StatefulWidget {
  const DeclinedOrdersPage({super.key});

  @override
  State<DeclinedOrdersPage> createState() => _DeclinedOrdersPageState();
}

class _DeclinedOrdersPageState extends State<DeclinedOrdersPage> {
  @override
  void initState() {
    getOrders();
    super.initState();
  }

  getOrders() async {
    Provider.of<OrderProvider>(context, listen: false).getOrders(status: "5");
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<OrderProvider>(
      builder: (context, provider, child) {
        return ListView.builder(
          itemCount: provider.declined.length,
          itemBuilder: (context, index) {
            var order = provider.declined[index];
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: OrderDetailsCard(order: order),
            );
          },
        );
      },
    );
  }
}
