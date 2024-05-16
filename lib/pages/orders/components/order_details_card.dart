import 'package:services_app/models/order_model.dart';
import 'package:services_app/utils/resources.dart';

class OrderDetailsCard extends StatelessWidget {
  const OrderDetailsCard({
    super.key,
    required this.order,
  });
  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    var langCode = context.locale.languageCode == 'tr'
        ? 'tk'
        : context.locale.languageCode;
    return Container(
      width: double.infinity,
      height: 265 * ratio,
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xffe6e6e6),
        ),
        borderRadius: BorderRadius.circular(10 * ratio),
      ),
      child: Padding(
        padding: AppConstants().setHPadding(14 * ratio),
        child: Column(
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const CircleAvatar(
                child: Icon(Icons.person),
              ),
              title: Text(
                order.worker == null ? '' : order.worker!['fullname'],
                style: Fonts().s16w600(ratio),
              ),
              subtitle: Text(
                'Order confirmed by',
                style: Fonts().s12w400(ratio),
              ),
            ),
            OrderDetailTile(
              title: LocaleKeys.service.tr(),
              desc: order.services[0].title[langCode],
            ),
            Gap(26 * ratio),
            OrderDetailTile(
              title: LocaleKeys.category.tr(),
              desc: order.services[0].title[langCode],
            ),
            Gap(26 * ratio),
            OrderDetailTile(
              title: LocaleKeys.dateAndTime.tr(),
              desc:
                  '${DateFormat("dd MMMM, yyyy", 'ru_RU').format(order.date)} | ${order.time.substring(0, 5)}',
            ),
            Gap(26 * ratio),
            OrderDetailTile(
                title: LocaleKeys.duration.tr(),
                desc: order.timeDuration ?? '-'),
          ],
        ),
      ),
    );
  }
}
