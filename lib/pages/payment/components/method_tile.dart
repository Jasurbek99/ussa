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
        height: 110 * ratio,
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
                style: Fonts().s14w600(ratio),
              ),
              Gap(12 * ratio),
              Text(
                'Altyn Asyr',
                style: Fonts().s14w600(ratio),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
