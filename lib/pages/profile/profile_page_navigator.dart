import 'package:services_app/utils/resources.dart';

class ProfilePageNavigator extends StatefulWidget {
  const ProfilePageNavigator({super.key, this.navKey});
  final GlobalKey<NavigatorState>? navKey;
  @override
  State<ProfilePageNavigator> createState() => _ProfilePageNavigatorState();
}

class _ProfilePageNavigatorState extends State<ProfilePageNavigator> {
  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: widget.navKey ??
          Provider.of<PagesKeyProvider>(context, listen: false).profilePageKey,
      initialRoute: '/',
      onGenerateRoute: (routeSettings) {
        late Widget page;
        switch (routeSettings.name) {
          case '/':
            page = const ProfilePage();
            break;

          default:
        }
        return MaterialPageRoute(builder: (context) => page);
      },
    );
  }
}
