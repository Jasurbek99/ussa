import 'package:services_app/utils/resources.dart';

class CustomIconButton extends StatelessWidget {
  const CustomIconButton({
    super.key,
    required this.icon,
    required this.onTap,
  });
  final Icon icon;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Container(
      height: 30 * ratio,
      width: 30 * ratio,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xffEFF4F9),
      ),
      child: IconButton(
        iconSize: 16,
        splashRadius: 1,
        onPressed: onTap,
        icon: icon,
      ),
    );
  }
}
