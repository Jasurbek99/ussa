import 'package:services_app/utils/resources.dart';

class TermsCheckbox extends StatefulWidget {
  const TermsCheckbox({super.key});

  @override
  State<TermsCheckbox> createState() => _TermsCheckboxState();
}

class _TermsCheckboxState extends State<TermsCheckbox> {
  bool? isChecked = false;
  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    var provider = context.read<AuthProvider>();
    return GestureDetector(
      onTap: () {
        setState(() {
          isChecked = !isChecked!;
          provider.setCheckBoxValue(isChecked);
        });
      },
      child: Row(
        children: [
          Container(
            width: 20 * ratio,
            height: 20 * ratio,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.helperText),
              borderRadius: BorderRadius.circular(4 * ratio),
            ),
            child: Checkbox(
              value: isChecked,
              checkColor: AppColors.activeColor,
              side: BorderSide.none,
              onChanged: (newValue) {
                setState(() {
                  isChecked = !isChecked!;
                  provider.setCheckBoxValue(isChecked);
                });
              },
            ),
          ),
          Gap(10 * ratio),
          Expanded(
            child: Text(
              AppLocalizations.of(context)!.agreeWith,
              style: Fonts().s12w500(ratio),
            ),
          ),
        ],
      ),
    );
  }
}
