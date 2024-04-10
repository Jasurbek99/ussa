import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:services_app/pages/profile/profile_page.dart';
import 'package:services_app/providers/pages_key_provider.dart';

class ProfilePageNavigator extends StatefulWidget {
  const ProfilePageNavigator({super.key});

  @override
  State<ProfilePageNavigator> createState() => _ProfilePageNavigatorState();
}

class _ProfilePageNavigatorState extends State<ProfilePageNavigator> {
  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: Provider.of<PagesKeyProvider>(context, listen: false).profilePageKey,
      initialRoute: '/',
      onGenerateRoute: (routeSettings) {
        late Widget page;
        switch (routeSettings.name) {
          case '/':
            page = ProfilePage();
            break;

          default:
        }
        return MaterialPageRoute(builder: (context) => page);
      },
    );
  }
}
