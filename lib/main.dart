import 'package:services_app/providers/registration_provider.dart';
import 'package:services_app/utils/resources.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
