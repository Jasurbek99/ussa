import 'package:services_app/utils/resources.dart';

class Fonts {
  TextStyle getButtonLabelStyle(double ratio, bool isFilled) {
    return TextStyle(
      color: isFilled ? AppColors.appWhite : AppColors.activeColor,
      fontSize: 14 * ratio,
      fontWeight: FontWeight.w500,
    );
  }

  TextStyle s10w400(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 10 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s18w400(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 18 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s18w500(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: 18 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s18w600(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 18 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s18w700(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w700,
      fontSize: 18 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s40w500(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: 40 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s30w500(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: 30 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s12w500(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: 12 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s12w600(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 12 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s12w300(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w300,
      fontSize: 12 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s12w400(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 12 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s13w500(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: 13 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s14w400(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 14 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s14w500(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: 14 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s14w600(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: 14 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s14w700(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w700,
      fontSize: 14 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s15w600(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 15 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s15w400(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 15 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s15w500(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: 15 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s16w400(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 16 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s16w500(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: 16 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s16w600(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 16 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s20w500(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: 20 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s20w600(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 20 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s26w600(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 26 * ratio,
      color: AppColors.defaultText,
    );
  }

  TextStyle s20w700(double ratio) {
    return TextStyle(
      fontWeight: FontWeight.w700,
      fontSize: 20 * ratio,
      color: AppColors.defaultText,
    );
  }

  static TextStyle s13w400 = const TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 14,
    color: AppColors.textBlack,
  );
}
