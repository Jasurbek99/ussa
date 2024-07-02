import 'package:services_app/utils/resources.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.appWhite,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(
          AppLocalizations.of(context)!.notifications,
          style: Fonts().s20w500(ratio),
        ),
      ),
      backgroundColor: AppColors.appWhite,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Row(),
          SvgPicture.asset(
            'assets/icons/offline_image.svg',
            width: 300 * ratio,
            height: 210 * ratio,
          ),
          Gap(10 * ratio),
          Text(
            AppLocalizations.of(context)!.noNotification,
            style: Fonts().s18w500(ratio),
          ),
        ],
      ),
    );
  }
}
