import 'package:services_app/utils/resources.dart';

class OrderDetailsCard extends StatelessWidget {
  const OrderDetailsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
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
                'Irina Kurbanovna',
                style: Fonts().s16w600(ratio),
              ),
              subtitle: Text(
                'Order confirmed',
                style: Fonts().s12w400(ratio),
              ),
            ),
            const OrderDetailTile(title: 'Service', desc: 'Lights'),
            Gap(26 * ratio),
            const OrderDetailTile(title: 'Category', desc: 'Electric'),
            Gap(26 * ratio),
            const OrderDetailTile(
                title: 'Date&Time', desc: 'Mart 12, 2024 | 10:00'),
            Gap(26 * ratio),
            const OrderDetailTile(title: 'Duration', desc: '2 hour(s)'),
          ],
        ),
      ),
    );
  }
}
