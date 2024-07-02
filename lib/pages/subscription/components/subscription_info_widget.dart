import '../../../utils/resources.dart';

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
                              "${AppLocalizations.of(context)!.remainingTime}:",
                              style: Fonts()
                                  .s14w500(ratio)
                                  .copyWith(color: AppColors.appWhite),
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            Text(
                              authProvider.selfDetails!.subscription!.untilTime(
                                  AppLocalizations.of(context)!.day,
                                  AppLocalizations.of(context)!.hour),
                              style: Fonts()
                                  .s14w400(ratio)
                                  .copyWith(color: AppColors.appWhite),
                            ),
                          ],
                        ),
                        Text(
                          "${AppLocalizations.of(context)!.orderCount}  ${authProvider.selfDetails!.subscription!.count}",
                          style: Fonts()
                              .s14w400(ratio)
                              .copyWith(color: AppColors.appWhite),
                        ),
                        Text(
                          "${AppLocalizations.of(context)!.left}  ${authProvider.selfDetails!.subscription!.count - authProvider.selfDetails!.subscription!.amountOfUse}",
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
                              AppLocalizations.of(context)!.noSubscription,
                              style: Fonts()
                                  .s14w500(ratio)
                                  .copyWith(color: AppColors.appWhite),
                            ),
                            Text(
                              AppLocalizations.of(context)!.buySubscription,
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
