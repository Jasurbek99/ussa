import 'package:services_app/utils/resources.dart';

class CustomTextField extends StatelessWidget {
  // const CategoriesPage({super.key, this.initialIndex = 0})
  const CustomTextField({
    super.key,
    required this.helperText,
    required this.hintText,
    required this.isPhone,
    required this.inputType,
    required this.controller,
    this.initialIndex = 0,
  });
  final String helperText;
  final String hintText;
  final bool isPhone;
  final int initialIndex;
  final TextInputType inputType;
  final TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(),
        Text(
          helperText,
          style: Fonts().s12w500(ratio).copyWith(color: AppColors.helperText),
        ),
        TextFormField(
          controller: controller,
          // onTapOutside: (event) {
          //   FocusScope.of(context).unfocus();
          // },

          maxLength: isPhone ? 8 : null,
          keyboardType: inputType,
          showCursor: true,
          decoration: InputDecoration(
            prefixText: isPhone ? hintText : null,
            hintText: isPhone ? null : hintText,
            // prefix: isPhone ? Text(hintText) : null,
            focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(
                color: AppColors.activeColor,
                width: 2,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
