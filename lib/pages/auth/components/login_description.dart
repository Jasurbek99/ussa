import 'package:services_app/utils/resources.dart';

class LoginDescription extends StatelessWidget {
  const LoginDescription({super.key});

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Row(
      children: [
        Image.asset('assets/icons/error_icon.png'),
        Gap(10 * ratio),
        Expanded(
          child: Text(
            'You can log in confirming with the code we sent to your phone number',
            style: Fonts().s12w400(ratio),
          ),
        ),
      ],
    );
  }
}
