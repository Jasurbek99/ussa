import 'package:services_app/utils/resources.dart';

class ServiceCard extends StatelessWidget {
  const ServiceCard({
    super.key,
    required this.imageAsset,
    required this.title,
    required this.onTap,
  });
  final String imageAsset;
  final String title;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 155 * ratio,
            height: 160 * ratio,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16 * ratio),
            ),
            child: Image.asset(
              imageAsset,
              fit: BoxFit.fill,
            ),
          ),
          Padding(
            padding: AppConstants().setLeftPadding(5 * ratio),
            child: Text(
              title,
              style: Fonts().s20w500(ratio),
            ),
          ),
        ],
      ),
    );
  }
}
