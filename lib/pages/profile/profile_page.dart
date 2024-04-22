import 'package:services_app/utils/resources.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  final List<String> iconAssets = [
    'assets/icons/notification.png',
    'assets/icons/mail.png',
    'assets/icons/person.png',
    'assets/icons/lock.png',
    'assets/icons/payment.png',
    'assets/icons/person_outlined.png',
    'assets/icons/terms_paper.png',
    'assets/icons/phone.png',
    'assets/icons/log_out.png',
  ];
  final List<String> itemLabels = [
    'Notifications',
    'Email',
    'Personal information',
    'Password',
    'Subscriptions',
    'About Us',
    'Terms and conditions',
    'Contact Us',
    'Log out'
  ];

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.appWhite,
        elevation: 0,
        title: Text(
          'Hasabym',
          style: Fonts().s20w500(ratio),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: AppConstants().setHPadding(20 * ratio),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(title: 'Abuna'),
              const SubscriptionInfoWidget(),
              const SectionHeader(title: 'Account'),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 5,
                itemBuilder: (context, index) {
                  return ProfilePageItem(
                    iconAsset: iconAssets[index],
                    label: itemLabels[index],
                    onTap: null,
                  );
                },
              ),
              const SectionHeader(title: 'Support'),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 4,
                itemBuilder: (context, index) {
                  return ProfilePageItem(
                      iconAsset: iconAssets[index + 5],
                      label: itemLabels[index + 5],
                      onTap: null);
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
