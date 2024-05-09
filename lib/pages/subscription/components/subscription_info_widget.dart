import 'package:services_app/utils/resources.dart';

class SubscriptionInfoWidget extends StatelessWidget {
  const SubscriptionInfoWidget({
    super.key,
    required this.isSubscribed,
  });
  final bool isSubscribed;

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Padding(
      padding: AppConstants().setBottomPadding(10 * ratio),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.activeColor.withOpacity(.7),
          border: Border.all(color: AppColors.inactiveColor),
          borderRadius: BorderRadius.circular(6 * ratio),
        ),
        width: double.infinity,
        height: 67 * ratio,
        child: Padding(
          padding: AppConstants().setHPadding(20 * ratio),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    isSubscribed ? 'Galan mohlet' : 'Abuna yok',
                    style: Fonts()
                        .s14w500(ratio)
                        .copyWith(color: AppColors.appWhite),
                  ),
                  Text(
                    isSubscribed ? '7 gun 12 sagat' : 'Hyzmaty birikdirin',
                    style: Fonts()
                        .s14w400(ratio)
                        .copyWith(color: AppColors.appWhite),
                  ),
                ],
              ),
              isSubscribed
                  ? const SizedBox()
                  : Icon(
                      Icons.arrow_forward_ios,
                      size: 20 * ratio,
                      color: AppColors.appWhite,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
