import 'package:services_app/utils/resources.dart';

class SubscriptionTile extends StatelessWidget {
  const SubscriptionTile({super.key});

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Padding(
      padding:
          AppConstants().setVPadding(33 * ratio).copyWith(left: 17 * ratio),
      child: Container(
        width: 222 * ratio,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18 * ratio),
          boxShadow: [
            BoxShadow(
              color: AppColors.appBlack.withOpacity(0.25),
              blurRadius: 3.3,
              spreadRadius: 0,
              offset: const Offset(0, 0),
            )
          ],
          color: AppColors.appWhite,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Gap(30 * ratio),
            SizedBox(
              width: 158 * ratio,
              height: 106 * ratio,
              // color: AppColors.activeColor,
              child: Image.asset('assets/images/subs_image.png'),
            ),
            Gap(18 * ratio),
            Text(
              '7X2',
              style: Fonts().s18w700(ratio).copyWith(
                    color: AppColors.activeColor,
                  ),
            ),
            Text(
              '132 manat',
              style: Fonts().s16w500(ratio),
            ),
            Padding(
              padding: AppConstants().setHPadding(18 * ratio),
              child: const Divider(),
            ),
            Padding(
              padding: AppConstants().setHPadding(22 * ratio),
              child: Text(
                AppConstants.subscriptionText,
                maxLines: 8,
                textAlign: TextAlign.center,
                style: Fonts()
                    .s12w500(ratio)
                    .copyWith(color: AppColors.helperText),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
