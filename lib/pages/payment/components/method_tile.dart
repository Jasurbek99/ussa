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
    return Padding(
      padding: AppConstants().setVPadding(10 * ratio),
      child: Container(
        width: 335 * ratio,
        height: 120 * ratio,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.appWhite,
          border: Border.all(
            color: isSelected
                ? AppColors.activeColor
                : const Color(0xff808080).withOpacity(.5),
          ),
        ),
        child: Padding(
          padding: AppConstants().setSymPadding(12 * ratio, 14 * ratio),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    method.holderName,
                    style: Fonts().s14w700(ratio),
                  ),
                  Text(
                    method.expiryDate,
                    style: Fonts().s14w600(ratio),
                  ),
                ],
              ),
              Gap(12 * ratio),
              Text(
                // method.cardNumber,
                '${method.cardNumber.substring(0, 4)} .... .... ${method.cardNumber.substring(15, 19)}',
                style: Fonts().s14w500(ratio),
              ),
              Gap(12 * ratio),
              Text(
                method.bankType,
                style: Fonts().s14w500(ratio),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
