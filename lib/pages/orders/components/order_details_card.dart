import 'package:services_app/models/order_model.dart';
import 'package:services_app/pages/orders/components/decline_button.dart';
import 'package:services_app/providers/settings_provider.dart';
import 'package:services_app/utils/resources.dart';

class OrderDetailsCard extends StatelessWidget {
  const OrderDetailsCard({
    super.key,
    required this.order,
    this.provider,
    this.isUpcoming = false,
  });
  final OrderModel order;
  final OrderProvider? provider;
  final bool isUpcoming;

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    // var langCode = context.locale.languageCode == 'tr'
    //     ? 'tk'
    //     : context.locale.languageCode;
    return Container(
      width: double.infinity,
      height: isUpcoming ? 300 * ratio : 265 * ratio,
      decoration: BoxDecoration(
        color: AppColors.appWhite,
        border: Border.all(
          color: const Color(0xffe6e6e6),
        ),
        borderRadius: BorderRadius.circular(10 * ratio),
      ),
      child: Padding(
        padding: AppConstants().setHPadding(14 * ratio),
        child: Column(
          children: [
            order.status != 1
                ? ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const CircleAvatar(
                      child: Icon(Icons.person),
                    ),
                    title: Text(
                      order.worker == null ? '' : order.worker!['fullname'],
                      style: Fonts().s16w600(ratio),
                    ),
                    subtitle: Text(
                      'Worker',
                      style: Fonts().s12w400(ratio),
                    ),
                  )
                : SizedBox(
                    height: 60 * ratio,
                  ),
            OrderDetailTile(
              title: AppLocalizations.of(context)!.service,
              desc: order.getServiceName(
                  Provider.of<SettingsProvider>(context, listen: false)
                      .localeCode),
            ),
            Gap(26 * ratio),
            OrderDetailTile(
              title: AppLocalizations.of(context)!.category,
              desc: order.getServiceName(
                  Provider.of<SettingsProvider>(context, listen: false)
                      .localeCode),
            ),
            Gap(26 * ratio),
            OrderDetailTile(
              title: AppLocalizations.of(context)!.dateAndTime,
              desc:
                  '${DateFormat("dd MMMM, yyyy", 'ru_RU').format(order.date)} | ${order.time.substring(0, 5)}',
            ),
            // Gap(26 * ratio),
            // OrderDetailTile(
            //     title: AppLocalizations.of(context)!.duration,
            //     desc: order.timeDuration != null
            //         ? '${order.timeDuration} sagat'
            //         : '-'),
            Gap(isUpcoming ? 10 * ratio : 0),
            isUpcoming
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      DeclineButton(
                        onTap: () => _showDeclineDialog(
                            context, ratio, provider!, order.id),
                      ),
                    ],
                  )
                : const SizedBox()
          ],
        ),
      ),
    );
  }

  void _showDeclineDialog(
    BuildContext context,
    double ratio,
    OrderProvider provider,
    int orderId,
  ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18.0),
          ),
          child: Container(
            width: 335,
            height: 290,
            decoration: BoxDecoration(
              color: AppColors.appWhite,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Gap(30 * ratio),
                Container(
                  width: 80 * ratio,
                  height: 80 * ratio,
                  decoration: const BoxDecoration(
                    color: AppColors.activeColor,
                    shape: BoxShape.circle,
                  ),
                  child: SizedBox(
                    height: 30 * ratio,
                    width: 30 * ratio,
                    child: SvgPicture.asset(
                      'assets/icons/dialog_icon.svg',
                      fit: BoxFit.none,
                    ),
                  ),
                ),
                SizedBox(height: 16.0 * ratio),
                Text(
                  AppLocalizations.of(context)!.declineOrderPreMsg,
                  textAlign: TextAlign.center,
                  style: Fonts().s16w500(ratio),
                ),
                Gap(25 * ratio),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: 120 * ratio,
                        height: 48 * ratio,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.errorColor,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            AppLocalizations.of(context)!.no,
                            style: Fonts().s14w500(ratio).copyWith(
                                  color: AppColors.errorColor,
                                ),
                          ),
                        ),
                      ),
                    ),
                    Gap(30 * ratio),
                    InkWell(
                      onTap: () {
                        provider.declineOrder(orderId).then((response) {
                          if (response != null && response.statusCode == 200) {
                            Navigator.pop(context);
                          }
                        });
                      },
                      child: Container(
                        width: 120 * ratio,
                        height: 48 * ratio,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: AppColors.activeColor),
                        child: Center(
                          child: Text(
                            AppLocalizations.of(context)!.yes,
                            style: Fonts()
                                .s14w500(ratio)
                                .copyWith(color: AppColors.appWhite),
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
