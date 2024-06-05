import 'package:services_app/utils/resources.dart';

class NoInternetPage extends StatelessWidget {
  const NoInternetPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Icon(Icons.wifi_off, size: 100, color: Colors.grey),
            const SizedBox(height: 20),
            Text(
              LocaleKeys.noInternet.tr(),
              style: Fonts().s20w700(ratio),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
