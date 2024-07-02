import 'package:services_app/utils/resources.dart';

class DeclineButton extends StatelessWidget {
  const DeclineButton({
    super.key,
    required this.onTap,
  });
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 42 * ratio,
        width: 140 * ratio,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.errorColor),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Center(
          child: Text(
            AppLocalizations.of(context)!.toDecline,
            style: Fonts().s16w500(ratio).copyWith(color: AppColors.errorColor),
          ),
        ),
      ),
    );
  }
}
