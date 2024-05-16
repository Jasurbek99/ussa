import 'package:services_app/utils/resources.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;
  // int _selectedIndex = 0;
  PageController _controller = PageController();

  @override
  void initState() {
    super.initState();
    _currentIndex = 0;
    _controller = PageController(initialPage: _currentIndex);
    getUserDetails();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  getUserDetails() async {
    Provider.of<AuthProvider>(context, listen: false).getUserDetails();
    Provider.of<SubscriptionProvider>(context, listen: false).getUserData();
  }

  @override
  Widget build(BuildContext context) {
    DateTime timeBackPressed = DateTime.now();
    var activeKey = context.read<PagesKeyProvider>().activePageKey;
    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () async {
        if (activeKey.currentState!.canPop()) {
          activeKey.currentState!.pop();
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
            const message = 'Çykmak üçin gaýtadan basyň!';
            Fluttertoast.showToast(
              msg: message,
              fontSize: 18,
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
            Provider.of<PagesKeyProvider>(context, listen: false)
                .setActiveKey(index);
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
            HomePageNavigator(),
            OrdersPageNavigator(),
            ProfilePageNavigator()
          ],
        ),
      ),
    );
  }
}
