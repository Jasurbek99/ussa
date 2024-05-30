import 'dart:io';

import 'package:services_app/utils/resources.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
    required this.activeKey,
    this.title,
    required this.backgorundColor,
  });
  final GlobalKey<NavigatorState> activeKey;
  final String? title;
  final Color backgorundColor;

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return AppBar(
      backgroundColor: backgorundColor,
      automaticallyImplyLeading: false,
      surfaceTintColor: AppColors.appWhite,
      centerTitle: !Platform.isAndroid,
      title: title != null
          ? Text(
              title!,
              style: Fonts().s20w500(ratio),
            )
          : null,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () {
          activeKey.currentState!.pop();
        },
      ),
    );
  }
}
