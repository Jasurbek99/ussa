import 'package:services_app/utils/resources.dart';

class HourTile extends StatelessWidget {
  const HourTile({
    super.key,
    required this.hour,
    required this.isSelected,
  });
  final bool isSelected;
  final int hour;

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Padding(
      padding: AppConstants().setRightPadding(16 * ratio),
      child: Container(
        height: 36 * ratio,
        width: 70 * ratio,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.activeColor),
          borderRadius: BorderRadius.circular(16 * ratio),
          color: isSelected ? AppColors.activeColor : null,
        ),
        child: Center(
          child: Text(
            hour < 10 ? "0$hour:00" : '$hour:00',
            style: Fonts().s13w500(ratio).copyWith(
                  color: isSelected ? AppColors.appWhite : Colors.blue,
                ),
          ),
        ),
      ),
    );
  }
}
