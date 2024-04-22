import 'package:services_app/utils/resources.dart';

class SubscriptionInfoWidget extends StatelessWidget {
  const SubscriptionInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Padding(
      padding: AppConstants().setBottomPadding(10 * ratio),
      child: Container(
        decoration: BoxDecoration(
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
                    'Galan mohlet',
                    style: Fonts().s14w500(ratio),
                  ),
                  Text(
                    '7 gun 12 sagat',
                    style: Fonts().s14w400(ratio),
                  ),
                ],
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 20 * ratio,
                color: AppColors.darkBlue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
