import 'package:flutter/widgets.dart';
import 'package:services_app/utils/locale/src/tk_cupertino_localizations.dart';
import 'package:services_app/utils/locale/src/tk_material_localizations.dart';

class TkDelegates {
  // Hidden constuctor
  TkDelegates._();

  /// Provides list of localization delegates related to Turkmen language
  ///
  /// Returns ios/android localized delegates, in case if ios is not needed
  /// use direct delegate: [TkMaterialLocalization.delegate]
  static const Iterable<LocalizationsDelegate<dynamic>> delegates = [
    TkMaterialLocalization.delegate,
    TkCupertinoLocalization.delegate
  ];
}
