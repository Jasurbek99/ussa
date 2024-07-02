import 'package:services_app/utils/resources.dart';

class ForgotDescription extends StatelessWidget {
  const ForgotDescription({super.key});

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Row(
      children: [
        Image.asset('assets/icons/error_icon.png'),
        Gap(10 * ratio),
        Expanded(
          child: Text(
            AppLocalizations.of(context)!.forgotPasswordMsg,
            style: Fonts().s12w400(ratio),
          ),
        ),
      ],
    );
  }
}
