import 'package:services_app/utils/resources.dart';

class AddCartTextField extends StatelessWidget {
  const AddCartTextField({
    super.key,
    required this.hintText,
    required this.controller,
    required this.keyboardType,
    this.inputformatters,
    this.onChanged,
    this.onFieldSubmitted,
    this.textInputAction,
  });
  final String hintText;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputformatters;
  final void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return SizedBox(
      height: 48 * ratio,
      child: TextFormField(
        onChanged: onChanged,
        onFieldSubmitted: onFieldSubmitted,
        textInputAction: textInputAction,
        controller: controller,
        keyboardType: keyboardType,
        inputFormatters: inputformatters,
        decoration: InputDecoration(
          fillColor: AppColors.appWhite,
          filled: true,
          hintText: hintText,
          hintStyle:
              Fonts().s14w400(ratio).copyWith(color: AppColors.helperText),
          border: InputBorder.none,
          enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColors.textBlack),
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
