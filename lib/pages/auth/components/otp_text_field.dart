import 'package:flutter/services.dart';
import 'package:services_app/utils/resources.dart';

class OtpTextField extends StatelessWidget {
  const OtpTextField({
    super.key,
    this.controller,
    required this.borderColor,
    this.onChanged,
  });
  final TextEditingController? controller;
  final Color borderColor;
  final Function(String)? onChanged;
  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Container(
      decoration: BoxDecoration(
          color: AppColors.activeColor.withOpacity(0.25),
          borderRadius: const BorderRadius.all(
            Radius.circular(10),
          ),
          border: Border.all(color: borderColor)),
      height: 58,
      width: 58,
      child: Center(
        child: TextFormField(
          scrollPadding: const EdgeInsets.only(bottom: 10),
          onChanged: onChanged,
          style: Fonts().s20w700(ratio),
          decoration: InputDecoration(
              // hintText: ".",
              hintStyle: Fonts().s20w700(ratio),
              border: InputBorder.none),
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          controller: controller,
          autofocus: true,
          autovalidateMode: AutovalidateMode.always,
          inputFormatters: [
            LengthLimitingTextInputFormatter(1),
            FilteringTextInputFormatter.digitsOnly,
          ],
        ),
      ),
    );
  }
}
