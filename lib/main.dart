import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:services_app/providers/connectivity_service.dart';
import 'package:services_app/providers/selection_provider.dart';
import 'package:services_app/utils/notification_services.dart';
import 'package:services_app/utils/resources.dart';
import 'package:services_app/widgets/connectivity_aware_page.dart';

import 'providers/settings_provider.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  log('Handling a background message: ${message.messageId}');
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  await NotificationServices().isRefreshToken();
  await NotificationServices().getToken();
  var prefs = await SharedPreferences.getInstance();
  final bool? isOnboardingDone = prefs.getBool(AppConstants.isOnboardingDone);
  runApp(
      // EasyLocalization(
      //   supportedLocales: const [
      //     Locale('en', 'US'),
      //     Locale('ru', 'RU'),
      //     Locale('tr'),
      //   ],
      //   path: 'assets/translations',
      //   fallbackLocale: const Locale('tr'),
      //   startLocale: const Locale('tr'),
      //   child:
      MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => PagesKeyProvider()),
      ChangeNotifierProvider(create: (_) => AuthProvider()),
      ChangeNotifierProvider(create: (_) => ServiceProvider()),
      ChangeNotifierProvider(create: (_) => SubscriptionProvider()),
      ChangeNotifierProvider(create: (_) => PaymentMethodProvider()),
      ChangeNotifierProvider(create: (_) => UserDetailsProvider()),
      ChangeNotifierProvider(create: (_) => OrderProvider()),
      ChangeNotifierProvider(create: (_) => ConnectivityService()),
      ChangeNotifierProvider(create: (_) => SelectionProvider()),
      ChangeNotifierProvider(create: (_) => SettingsProvider()),
    ],
    child:
        //  DevicePreview(
        //   enabled: !kReleaseMode,
        //   builder: (context) =>
        MyApp(
      isOnboardingDone: isOnboardingDone,
    ),
  )
      //),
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
    return MaterialApp(
      title: 'Ussa',
      locale: Locale(Provider.of<SettingsProvider>(context).localeCode),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      // localizationsDelegates: [
      //   ...context.localizationDelegates,
      //   TkCupertinoLocalization.delegate,
      //   TkMaterialLocalization.delegate,
      // ],
      // supportedLocales: const [
      //   Locale('en', 'US'),
      //   Locale('ru', 'RU'),
      //   Locale('tr'),
      // ],
      // locale: context.locale,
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
      home: const ConnectivityAwarePage(),
    );
  }
}
