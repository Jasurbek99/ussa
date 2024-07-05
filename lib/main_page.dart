import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:services_app/generated/app_localizations.dart';
import 'package:services_app/pages/home/home_page.dart';
import 'package:services_app/utils/resources.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key, this.index});
  final int? index;

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;
  // int _selectedIndex = 0;
  PageController _controller = PageController();

  @override
  void initState() {
    Provider.of<PagesKeyProvider>(context, listen: false).setInitialKey();
    _currentIndex = widget.index ?? 0;
    super.initState();
    requestPermission();
    FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      // Handle foreground messages here
      log('Got a message whilst in the foreground!');
      log('Message data: ${message.data}');

      if (message.notification != null) {
        log('Message also contained a notification: ${message.notification}');
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      // Handle messages that opened the app here
      log('Message clicked!');
    });
    _currentIndex = 0;
    _controller = PageController(initialPage: _currentIndex);
    getUserDetails();
  }

  void requestPermission() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      log('User granted permission');
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      log('User granted provisional permission');
    } else {
      log('User declined or has not accepted permission');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  getUserDetails() async {
    Provider.of<AuthProvider>(context, listen: false).getUserDetails();
    Provider.of<SubscriptionProvider>(context, listen: false)
      ..getUserData()
      ..getAboutUs()
      ..getPrivacy();
  }

  @override
  Widget build(BuildContext context) {
    DateTime timeBackPressed = DateTime.now();
    // var activeKey = context.read<PagesKeyProvider>().activePageKey;
    // ignore: deprecated_member_use
    return Consumer<PagesKeyProvider>(
      builder: (context, provider, child) {
        return WillPopScope(
          onWillPop: () async {
            if (provider.activePageKey.currentState!.canPop()) {
              provider.activePageKey.currentState!.pop();
              return false;
            } else if (_currentIndex != 0) {
              setState(() {
                _currentIndex = 0;
                // _selectedIndex = 0;
                _controller.jumpTo(0);
              });
              return false;
            } else {
              final difference = DateTime.now().difference(timeBackPressed);
              final isExitWorning = difference >= const Duration(seconds: 2);
              timeBackPressed = DateTime.now();
              if (isExitWorning) {
                final message = AppLocalizations.of(context)!.pressAgainMesg;
                Fluttertoast.showToast(
                  msg: message,
                  fontSize: 14,
                );
                return false;
              } else {
                Fluttertoast.cancel();
                // function for minimizing application
                return true;
              }
            }
          },
          child: Scaffold(
            drawerEnableOpenDragGesture: false,
            bottomNavigationBar: BottomNavBar(
              currentIndex: _currentIndex,
              onTap: (index) {
                provider.setActiveKey(index);
                setState(() {
                  _currentIndex = index;
                  _controller.jumpToPage(_currentIndex);
                });
              },
            ),
            body: PageView(
              physics: const NeverScrollableScrollPhysics(),
              controller: _controller,
              children: const [
                HomePage(),
                OrdersPageNavigator(),
                ProfilePageNavigator()
              ],
            ),
          ),
        );
      },
    );
  }
}
