import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:services_app/pages/orders/orders_page.dart';
import 'package:services_app/providers/pages_key_provider.dart';

class OrdersPageNavigator extends StatefulWidget {
  const OrdersPageNavigator({super.key});

  @override
  State<OrdersPageNavigator> createState() => _OrdersPageNavigatorState();
}

class _OrdersPageNavigatorState extends State<OrdersPageNavigator> {
  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: Provider.of<PagesKeyProvider>(context, listen: false).ordersPageKey,
      initialRoute: '/',
      onGenerateRoute: (routeSettings) {
        late Widget page;
        switch (routeSettings.name) {
          case '/':
            page = const OrdersPage();
            break;

          default:
        }
        return MaterialPageRoute(builder: (context) => page);
      },
    );
  }
}
