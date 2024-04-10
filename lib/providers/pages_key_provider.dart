import 'package:flutter/material.dart';

class PagesKeyProvider extends ChangeNotifier {
  final GlobalKey<NavigatorState> homePageKey = GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> ordersPageKey = GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> profilePageKey = GlobalKey<NavigatorState>();
  GlobalKey<NavigatorState> activePageKey = GlobalKey<NavigatorState>();

  setActiveKey(int index) {
    if (index == 0) {
      activePageKey = homePageKey;
    } else if (index == 1) {
      activePageKey = ordersPageKey;
    } else if (index == 2) {
      activePageKey = profilePageKey;
    }
  }

  setActiveKeyInitialValue() {
    activePageKey = homePageKey;
  }
}
