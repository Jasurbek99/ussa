import 'package:services_app/utils/resources.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.isFilled,
    required this.label,
    required this.onTap,
    required this.canTap,
    this.iconAsset,
  });
  final bool isFilled;
  final String label;
  final Function() onTap;
  final bool canTap;
  final String? iconAsset;

  @override
  Widget build(BuildContext context) {
    var ratio = AppConstants().getRatio(context);
    return GestureDetector(
      onTap: canTap ? onTap : () {},
      child: isFilled
          ? Container(
              width: 334 * ratio,
              height: 50 * ratio,
              decoration: BoxDecoration(
                color:
                    !canTap ? AppColors.inactiveColor : AppColors.activeColor,
                borderRadius: BorderRadius.circular(6 * ratio),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    label,
                    style: Fonts().getButtonLabelStyle(ratio, isFilled),
                  ),
                  iconAsset != null
                      ? Padding(
                          padding: AppConstants().setLeftPadding(10 * ratio),
                          child: SizedBox(
                            height: 16 * ratio,
                            width: 16 * ratio,
                            child: Image.asset(
                              iconAsset!,
                              fit: BoxFit.fill,
                            ),
                          ),
                        )
                      : const SizedBox(),
                ],
              ),
            )
          : Container(
              width: 334 * ratio,
              height: 50 * ratio,
              decoration: BoxDecoration(
                  border: Border.all(color: AppColors.activeColor),
                  borderRadius: BorderRadius.circular(6 * ratio),
                  color: !canTap ? AppColors.inactiveColor : null),
              child: Center(
                child: Text(
                  label,
                  style: Fonts().getButtonLabelStyle(ratio, isFilled),
                ),
              ),
            ),
    );
  }
}
