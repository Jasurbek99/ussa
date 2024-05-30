import 'package:flutter/material.dart';
import 'package:services_app/utils/resources.dart';

class AppConstants {
  double getRatio(BuildContext context) {
    return MediaQuery.of(context).size.width / 375;
  }

  EdgeInsets setSymPadding(double verticalPadding, double horizontalPadding) {
    return EdgeInsets.symmetric(
      vertical: verticalPadding,
      horizontal: horizontalPadding,
    );
  }

  EdgeInsets setHPadding(double horizontalPadding) {
    return EdgeInsets.symmetric(horizontal: horizontalPadding);
  }

  EdgeInsets setVPadding(double verticalPadding) {
    return EdgeInsets.symmetric(vertical: verticalPadding);
  }

  EdgeInsets setTopPadding(double paddingWithRatio) {
    return EdgeInsets.only(top: paddingWithRatio);
  }

  EdgeInsets setBottomPadding(double paddingWithRatio) {
    return EdgeInsets.only(bottom: paddingWithRatio);
  }

  EdgeInsets setRightPadding(double paddingWithRatio) {
    return EdgeInsets.only(right: paddingWithRatio);
  }

  EdgeInsets setLeftPadding(double paddingWithRatio) {
    return EdgeInsets.only(left: paddingWithRatio);
  }

  // static const String hostAPI = 'http://milligoshant.com.tm:90';
  // static const String hostAPI = 'http://172.16.19.104/ussa';
  static const String hostAPI = 'https://ussa.millihasap.com/ussa';

  static const String bearerToken =
      'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJJRCI6MiwiUGhvbmVOdW1iZXIiOiIrOTkzNjI3MjY1MzUiLCJSb2xlIjoiQURNSU4iLCJUb2tlbiI6ImFjY2VzcyIsImV4cCI6MTcxMjY4MjgxMn0.r6nRHrLNu_7y1RPCT_9mKd2QBcl5702aqtMEQBMRAEE';

  static const String isOnboardingDone = 'isOnboardingDone';

  static const String testImageAsset =
      'https://internt.slu.se/globalassets/mw/stod-serv/campus-och-hus/services.jpg?width=480&height=480&mode=crop&upscale=false';

  static const String accessTokenKey = 'ACCESS_TOKEN';

  static const String refreshTokenKey = 'REFRESH_TOKEN';

  static const String isSubscribedKey = 'isSubscribed';

  static const String onboardingText1 =
      'Мы предоставляем профессиональные услуги по выгодной цене';
  static const String onboardingText2 =
      'Наилучшие результаты и ваше удовлетворение — наш главный приоритет';
  static const String onboardingText3 =
      'Сделаем потрясающие изменения в вашем доме';
  static const String dummyText =
      'Lorem ipsum dolor sit amet. Non dolor placeat in quidem quas quo galisum adipisci in distinctio voluptatum et Quis nisi';
  static const String subscriptionText =
      'Bu hyzmatda hepdäniň dowamynda iki gezek, ussa müşderiden gerekli hyzmat barada soraýar we müşderi töleginiň hereket edýän döwründe çagyryş bolan halatynda hyzmat ýerine ýetirilýär.';
}
