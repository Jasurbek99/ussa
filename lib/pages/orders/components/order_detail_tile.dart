import 'package:services_app/utils/resources.dart';

class OrderDetailTile extends StatelessWidget {
  const OrderDetailTile({
    super.key,
    required this.title,
    required this.desc,
  });
  final String title;
  final String desc;

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Fonts().s15w400(ratio),
        ),
        Text(
          desc,
          style: Fonts().s15w600(ratio),
        ),
      ],
    );
  }
}
