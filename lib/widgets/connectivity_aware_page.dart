import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:services_app/providers/connectivity_service.dart';
import 'package:services_app/utils/resources.dart';
import 'package:services_app/widgets/no_internet_page.dart';

class ConnectivityAwarePage extends StatelessWidget {
  const ConnectivityAwarePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ConnectivityService>(
      builder: (context, connectivityService, child) {
        if (connectivityService.connectivityResult == ConnectivityResult.none) {
          return const NoInternetPage();
        } else {
          return const MainPage();
        }
      },
    );
  }
}
