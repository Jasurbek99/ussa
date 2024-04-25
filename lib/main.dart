import 'package:services_app/providers/order_provider.dart';
import 'package:services_app/utils/resources.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  var prefs = await SharedPreferences.getInstance();
  final bool? isOnboardingDone = prefs.getBool(AppConstants.isOnboardingDone);
  runApp(
    MyApp(
      isOnboardingDone: isOnboardingDone,
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.isOnboardingDone,
  });
  final bool? isOnboardingDone;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PagesKeyProvider()),
        ChangeNotifierProvider(create: (_) => RegistrationProvider()),
        ChangeNotifierProvider(create: (_) => ServiceProvider()),
        ChangeNotifierProvider(create: (_) => SubscriptionProvider()),
        ChangeNotifierProvider(create: (_) => PaymentMethodProvider()),
        ChangeNotifierProvider(create: (_) => UserDetailsProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0x000064d2),
            primary: const Color(0x000064d2),
          ),
          useMaterial3: true,
        ),
        home: isOnboardingDone == null
            ? const OnboardingPage()
            : const MainPage(),
      ),
    );
  }
}
