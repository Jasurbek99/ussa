import 'package:services_app/utils/resources.dart';

class MethodTile extends StatelessWidget {
  const MethodTile({
    super.key,
    required this.method,
    required this.isSelected,
  });
  final PaymentMethodModel method;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Container(
      width: 335 * ratio,
      height: 107 * ratio,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.smsCodeContainer,
        border: Border.all(
          color: isSelected ? AppColors.activeColor : AppColors.helperText,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(8.0 * ratio),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  method.ownerName,
                  style: Fonts().s14w700(ratio),
                ),
                Text(
                  method.cartPeriod,
                  style: Fonts().s14w600(ratio),
                ),
              ],
            ),
            Gap(12 * ratio),
            Text(
              '.... .... ${method.cartNumber.substring(8, 12)}',
              style: Fonts().s14w600(ratio),
            ),
            Gap(12 * ratio),
            Text(
              'Altyn Asyr card',
              style: Fonts().s14w600(ratio),
            ),
          ],
        ),
      ),
    );
  }
}
