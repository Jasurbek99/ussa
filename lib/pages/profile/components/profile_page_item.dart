import 'package:services_app/utils/resources.dart';

class ProfilePageItem extends StatelessWidget {
  const ProfilePageItem({
    super.key,
    required this.iconAsset,
    required this.label,
    required this.onTap,
  });
  final String iconAsset;
  final String label;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Padding(
      padding: AppConstants().setBottomPadding(8 * ratio),
      child: Container(
        height: 40 * ratio,
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.backgroundColor,
          borderRadius: BorderRadius.circular(6 * ratio),
        ),
        child: Padding(
          padding: AppConstants().setHPadding(20 * ratio),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Padding(
                    padding: AppConstants().setRightPadding(8 * ratio),
                    child: Image.asset(iconAsset),
                  ),
                  Text(
                    label,
                    style: Fonts().s14w500(ratio),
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
