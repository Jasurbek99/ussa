import 'package:services_app/utils/resources.dart';

class SubscriptionCard extends StatelessWidget {
  final String title;
  final String description;
  final double price;
  final SubscriptionModel subscription;

  const SubscriptionCard({
    super.key,
    required this.title,
    required this.description,
    required this.price,
    required this.subscription,
  });

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Padding(
      padding: AppConstants().setSymPadding(
        5 * ratio,
        16 * ratio,
      ),
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: AppColors.appBlack.withOpacity(.05),
              blurRadius: 4,
              spreadRadius: 1,
              offset: const Offset(0, 0),
            ),
          ],
          borderRadius: BorderRadius.circular(16 * ratio),
        ),
        child: Card(
          elevation: 0,
          surfaceTintColor: AppColors.appWhite,
          color: AppColors.appWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16 * ratio),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: Fonts()
                              .s18w700(ratio)
                              .copyWith(color: AppColors.activeColor),
                        ),
                        Text(
                          AppLocalizations.of(context)!
                              .subscriptionCount
                              .tr(args: [subscription.count.toString()]),
                          style: Fonts()
                              .s12w600(ratio)
                              .copyWith(color: AppColors.activeColor),
                        ),
                      ],
                    ),
                    Text(
                      '$price manat',
                      style: Fonts().s16w500(ratio),
                    ),
                  ],
                ),
                const Divider(),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
