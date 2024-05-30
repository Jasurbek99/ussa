import 'package:flutter/material.dart';

class PagesKeyProvider extends ChangeNotifier {
  GlobalKey<NavigatorState> homePageKey =
      GlobalKey<NavigatorState>(debugLabel: '_homePage');
  GlobalKey<NavigatorState> ordersPageKey =
      GlobalKey<NavigatorState>(debugLabel: '_ordersPage');
  GlobalKey<NavigatorState> profilePageKey =
      GlobalKey<NavigatorState>(debugLabel: '_profilePage');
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

  setInitialKey() {
    activePageKey = homePageKey;
    // notifyListeners();
  }

  // setActiveKeyInitialValue() {
  //   activePageKey = homePageKey;
  //   notifyListeners();
  // }
}
