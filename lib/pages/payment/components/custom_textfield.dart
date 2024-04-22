import 'package:services_app/utils/resources.dart';

class AddCartTextField extends StatelessWidget {
  const AddCartTextField({
    super.key,
    required this.hintText,
    required this.controller,
  });
  final String hintText;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return SizedBox(
      height: 48 * ratio,
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          fillColor: AppColors.smsCodeContainer,
          filled: true,
          hintText: hintText,
          hintStyle:
              Fonts().s14w500(ratio).copyWith(color: AppColors.helperText),
          border: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColors.greyBorder),
              borderRadius: BorderRadius.circular(6)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: const BorderSide(color: AppColors.activeColor),
          ),
        ),
      ),
    );
  }
}
