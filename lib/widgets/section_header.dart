import 'package:services_app/utils/resources.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  const SectionHeader({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Text(
      title,
      style: Fonts().s14w500(ratio),
    );
  }
}
