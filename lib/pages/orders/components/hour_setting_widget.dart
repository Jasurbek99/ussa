import 'package:services_app/utils/resources.dart';

class HourSettingWidget extends StatefulWidget {
  const HourSettingWidget({
    super.key,
    required this.decrement,
    required this.hour,
    required this.increment,
  });
  final Function() decrement;
  final int hour;
  final Function() increment;

  @override
  State<HourSettingWidget> createState() => _HourSettingWidgetState();
}

class _HourSettingWidgetState extends State<HourSettingWidget> {
  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Container(
      height: 65 * ratio,
      width: double.infinity,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: AppColors.appWhite,
          boxShadow: [
            BoxShadow(
              color: AppColors.appBlack.withOpacity(0.25),
              spreadRadius: 0,
              blurRadius: 0.4,
              offset: const Offset(0, 0),
            ),
          ]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: AppConstants().setLeftPadding(20 * ratio),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Work time',
                  style: Fonts().s15w600(ratio),
                ),
                Text(
                  'Duration of the work approximately',
                  style: Fonts().s10w400(ratio),
                ),
              ],
            ),
          ),
          Padding(
            padding: AppConstants().setRightPadding(20 * ratio),
            child: Row(
              children: [
                CustomIconButton(
                  icon: const Icon(Icons.remove),
                  onTap: widget.decrement,
                ),
                Padding(
                  padding: AppConstants().setSymPadding(
                    10 * ratio,
                    10 * ratio,
                  ),
                  child: Text(
                    '${widget.hour}',
                    style: Fonts().s15w600(ratio),
                  ),
                ),
                CustomIconButton(
                  icon: const Icon(Icons.add),
                  onTap: widget.increment,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
