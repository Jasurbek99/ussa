import 'package:services_app/pages/orders/components/order_details_card.dart';
import 'package:services_app/utils/resources.dart';

class CompletedOrdersPage extends StatefulWidget {
  const CompletedOrdersPage({super.key});

  @override
  State<CompletedOrdersPage> createState() => _CompletedOrdersPageState();
}

class _CompletedOrdersPageState extends State<CompletedOrdersPage> {
  @override
  void initState() {
    getOrders();
    super.initState();
  }

  getOrders() async {
    Provider.of<OrderProvider>(context, listen: false).getOrders(status: "4");
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<OrderProvider>(
      builder: (context, provider, child) {
        return ListView.builder(
          itemCount: provider.completed.length,
          itemBuilder: (context, index) {
            var order = provider.completed[index];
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
