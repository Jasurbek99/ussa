import 'package:services_app/pages/profile/components/about_us_page.dart';
import 'package:services_app/utils/resources.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final List<String> iconAssets = [
    'assets/icons/notification.svg',
    'assets/icons/payment.svg',
    'assets/icons/person.svg',
    'assets/icons/payment.svg',
    'assets/icons/language_icon.svg',
    'assets/icons/person_outlined.svg',
    'assets/icons/terms_paper.svg',
    'assets/icons/log_out.svg',
  ];

  final List<String> itemLabels = [
    LocaleKeys.notifications.tr(),
    LocaleKeys.myCards.tr(),
    LocaleKeys.personalInfo.tr(),
    LocaleKeys.subscriptions.tr(),
    LocaleKeys.language.tr(),
    LocaleKeys.aboutUs.tr(),
    LocaleKeys.termsAndConditions.tr(),
    LocaleKeys.toLogOut.tr(),
  ];

  final List<Widget> pages = [
    const AboutUsPage(),
    const AboutUsPage(),
    const AboutUsPage(),
    const AboutUsPage(),
    const AboutUsPage(),
    const AboutUsPage(),
    const AboutUsPage(),
    const AboutUsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    var activeKey = context.read<PagesKeyProvider>().activePageKey;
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
              const SubscriptionInfoWidget(
                isSubscribed: true,
              ),
              const SectionHeader(title: 'Account'),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 5,
                itemBuilder: (context, index) {
                  return ProfilePageItem(
                    iconAsset: iconAssets[index],
                    label: itemLabels[index],
                    onTap: index == 4
                        ? () {
                            langDialog(context);
                          }
                        : () {
                            activeKey.currentState!.push(
                              RouterHelper().getRouteBuilder(
                                context,
                                pages[index],
                              ),
                            );
                          },
                  );
                },
              ),
              const SectionHeader(title: 'Support'),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 3,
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

  Future<dynamic> langDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(LocaleKeys.chooseLang.tr()),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                GestureDetector(
                  onTap: () async {
                    // Change language to English
                    await context
                        .setLocale(context.supportedLocales[1])
                        .then((value) {
                      setState(() {
                        Navigator.pop(context);
                      });
                    });

                    // Call function to set English as the language
                    // For simplicity, it's not implemented here
                    // You would usually have a function to change the app's language
                  },
                  child: Text(LocaleKeys.russian.tr()),
                ),
                const Padding(
                  padding: EdgeInsets.all(8.0),
                ),
                GestureDetector(
                  onTap: () async {
                    // Change language to Turkmen
                    await context
                        .setLocale(context.supportedLocales[2])
                        .then((value) {
                      Navigator.pop(context);
                      setState(() {});
                    });

                    // Call function to set Spanish as the language
                    // For simplicity, it's not implemented here
                    // You would usually have a function to change the app's language
                  },
                  child: const Text('Turkmen'),
                ),
                // Add more languages as needed
              ],
            ),
          ),
        );
      },
    );
  }
}
