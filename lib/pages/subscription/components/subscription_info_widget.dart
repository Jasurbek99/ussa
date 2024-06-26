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
    // final authProvider = context.read<AuthProvider>();
    var activeKey = context.read<PagesKeyProvider>().activePageKey;
    return Consumer<AuthProvider>(builder: (context, authProvider, _) {
      return Padding(
        padding: AppConstants().setBottomPadding(10 * ratio),
        child: InkWell(
          onTap: (authProvider.selfDetails != null &&
                  authProvider.selfDetails!.subscription != null)
              ? () {}
              : () {
                  activeKey.currentState!.push(
                    RouterHelper().getRouteBuilder(
                      context,
                      const SubscriptionPage(),
                    ),
                  );
                },
          child: Container(
            decoration: BoxDecoration(
              color: (authProvider.selfDetails != null &&
                      authProvider.selfDetails!.subscription != null)
                  ? AppColors.activeColor.withOpacity(.7)
                  : AppColors.errorColor,
              borderRadius: BorderRadius.circular(6 * ratio),
            ),
            width: double.infinity,
            height: 90 * ratio,
            child: Padding(
              padding: AppConstants().setHPadding(20 * ratio),
              child: (authProvider.selfDetails != null &&
                      authProvider.selfDetails!.subscription != null)
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Text(
                              "${LocaleKeys.remainingTime.tr()}:",
                              style: Fonts()
                                  .s14w500(ratio)
                                  .copyWith(color: AppColors.appWhite),
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            Text(
                              authProvider.selfDetails!.subscription!
                                  .untilTime(),
                              style: Fonts()
                                  .s14w400(ratio)
                                  .copyWith(color: AppColors.appWhite),
                            ),
                          ],
                        ),
                        Text(
                          "${LocaleKeys.orderCount.tr()}  ${authProvider.selfDetails!.subscription!.count}",
                          style: Fonts()
                              .s14w400(ratio)
                              .copyWith(color: AppColors.appWhite),
                        ),
                        Text(
                          "${LocaleKeys.left.tr()}  ${authProvider.selfDetails!.subscription!.count - authProvider.selfDetails!.subscription!.amountOfUse}",
                          style: Fonts()
                              .s14w400(ratio)
                              .copyWith(color: AppColors.appWhite),
                        ),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              LocaleKeys.noSubscription.tr(),
                              style: Fonts()
                                  .s14w500(ratio)
                                  .copyWith(color: AppColors.appWhite),
                            ),
                            Text(
                              LocaleKeys.buySubscription.tr(),
                              style: Fonts()
                                  .s14w400(ratio)
                                  .copyWith(color: AppColors.appWhite),
                            ),
                          ],
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 20 * ratio,
                          color: AppColors.appWhite,
                        ),
                      ],
                    ),
            ),
          ),
        ),
      );
    });
  }
}
