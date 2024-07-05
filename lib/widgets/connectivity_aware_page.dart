import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:services_app/providers/connectivity_service.dart';
import 'package:services_app/providers/settings_provider.dart';
import 'package:services_app/utils/resources.dart';
import 'package:services_app/widgets/no_internet_page.dart';

class ConnectivityAwarePage extends StatefulWidget {
  const ConnectivityAwarePage({super.key});

  @override
  State<ConnectivityAwarePage> createState() => _ConnectivityAwarePageState();
}

class _ConnectivityAwarePageState extends State<ConnectivityAwarePage> {
  getLocale(BuildContext context) {
    log("get locale");
    Provider.of<SettingsProvider>(context, listen: false).getLocale();
  }

  @override
  void initState() {
    getLocale(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ConnectivityService>(
      builder: (context, connectivityService, child) {
        //  getLocale(context);
        if (connectivityService.connectivityResult == ConnectivityResult.none) {
          return const NoInternetPage();
        } else {
          return const MainPage();
        }
      },
    );
  }
}
