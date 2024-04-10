import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:services_app/pages/home/home_page.dart';
import 'package:services_app/providers/pages_key_provider.dart';

class HomePageNavigator extends StatefulWidget {
  const HomePageNavigator({super.key});

  @override
  State<HomePageNavigator> createState() => _HomePageNavigatorState();
}

class _HomePageNavigatorState extends State<HomePageNavigator> {
  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: Provider.of<PagesKeyProvider>(context, listen: false).homePageKey,
      initialRoute: '/',
      onGenerateRoute: (routeSettings) {
        late Widget page;
        switch (routeSettings.name) {
          case '/':
            page = const HomePage();
            break;

          default:
        }
        return MaterialPageRoute(builder: (context) => page);
      },
    );
  }
}
