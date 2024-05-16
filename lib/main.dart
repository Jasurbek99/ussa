import 'package:services_app/utils/resources.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  // Intl.defaultLocale = 'ru_RU';
  var prefs = await SharedPreferences.getInstance();
  final bool? isOnboardingDone = prefs.getBool(AppConstants.isOnboardingDone);
  runApp(
    EasyLocalization(
      supportedLocales: const [
        Locale('en', 'US'),
        Locale('ru', 'RU'),
        Locale('tr'),
      ],
      path: 'assets/translations',
      fallbackLocale: const Locale('tr'),
      startLocale: const Locale('tr'),
      child: MyApp(
        isOnboardingDone: isOnboardingDone,
      ),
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
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ServiceProvider()),
        ChangeNotifierProvider(create: (_) => SubscriptionProvider()),
        ChangeNotifierProvider(create: (_) => PaymentMethodProvider()),
        ChangeNotifierProvider(create: (_) => UserDetailsProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
      ],
      child: MaterialApp(
        title: 'Ussa',
        localizationsDelegates: context.localizationDelegates
          ..addAll(TkDelegates.delegates),
        supportedLocales: const [
          Locale('en', 'US'),
          Locale('ru', 'RU'),
          Locale('tr'),
        ],
        locale: context.locale,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0x000064d2),
            primary: const Color(0x000064d2),
          ),
          textSelectionTheme: TextSelectionThemeData(
            selectionColor: AppColors.activeColor.withOpacity(.5),
            cursorColor: Colors.black,
            selectionHandleColor: AppColors.activeColor.withOpacity(.5),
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
