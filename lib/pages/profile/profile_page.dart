import 'package:services_app/pages/profile/components/notifications_page.dart';
import 'package:services_app/pages/profile/components/personal_info_page.dart';
import 'package:services_app/pages/profile/components/terms_page.dart';
import 'package:services_app/utils/resources.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // final String _dialogResult = 'No result';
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
    const NotificationsPage(),
    const PaymentScreen(),
    const PersonalInfoPage(),
    const SubscriptionPage(),
    const AboutUsPage(),
    const AboutUsPage(),
    const TermsPage(),
    const AuthPage(isLogIn: false),
  ];

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    var activeKey = context.read<PagesKeyProvider>().activePageKey;
    final authProvider = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.appWhite,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(
          LocaleKeys.myAccount.tr(),
          style: Fonts().s20w500(ratio),
        ),
      ),
      backgroundColor: AppColors.appWhite,
      body: SingleChildScrollView(
        child: Padding(
          padding: AppConstants().setHPadding(20 * ratio),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(title: LocaleKeys.mySubscription.tr()),
              Gap(6 * ratio),
              SubscriptionInfoWidget(
                isSubscribed: (authProvider.selfDetails != null &&
                    authProvider.selfDetails!.subscription != null),
              ),
              SectionHeader(title: LocaleKeys.myAccount.tr()),
              Gap(10 * ratio),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 5,
                itemBuilder: (context, index) {
                  return ProfilePageItem(
                    iconAsset: iconAssets[index],
                    label: itemLabels[index],
                    onTap: index == 4
                        ? () async {
                            await _langDialog(ratio);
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
              Gap(10 * ratio),
              SectionHeader(title: LocaleKeys.support.tr()),
              Gap(10 * ratio),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 3,
                itemBuilder: (context, index) {
                  return ProfilePageItem(
                    iconAsset: (index + 5 == itemLabels.length - 1)
                        ? (authProvider.isLoggedIn == true)
                            ? iconAssets[index + 5]
                            : 'assets/icons/login.svg'
                        : iconAssets[index + 5],
                    label: (index + 5 == itemLabels.length - 1)
                        ? (authProvider.isLoggedIn == true)
                            ? itemLabels[index + 5]
                            : LocaleKeys.signUp.tr()
                        : itemLabels[index + 5],
                    onTap: () {
                      (index + 5 == itemLabels.length - 1)
                          ? (authProvider.isLoggedIn != true)
                              ? activeKey.currentState!.push(
                                  RouterHelper().getRouteBuilder(
                                    context,
                                    pages[index + 5],
                                  ),
                                )
                              : _logOutDialog(ratio, authProvider)
                          : activeKey.currentState!.push(
                              RouterHelper().getRouteBuilder(
                                context,
                                pages[index + 5],
                              ),
                            );
                    },
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _logOutDialog(double ratio, AuthProvider authProvider) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18.0),
          ),
          child: Container(
            width: 335,
            height: 290,
            decoration: BoxDecoration(
              color: AppColors.appWhite,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Gap(30 * ratio),
                Container(
                  width: 80 * ratio,
                  height: 80 * ratio,
                  decoration: const BoxDecoration(
                    color: AppColors.activeColor,
                    shape: BoxShape.circle,
                  ),
                  child: SizedBox(
                    height: 30 * ratio,
                    width: 30 * ratio,
                    child: SvgPicture.asset(
                      'assets/icons/dialog_icon.svg',
                      fit: BoxFit.none,
                    ),
                  ),
                ),
                SizedBox(height: 16.0 * ratio),
                Text(
                  LocaleKeys.logOutPreMsg.tr(),
                  textAlign: TextAlign.center,
                  style: Fonts().s16w500(ratio),
                ),
                Gap(25 * ratio),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: 120 * ratio,
                        height: 48 * ratio,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.errorColor,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            LocaleKeys.no.tr(),
                            style: Fonts().s14w500(ratio).copyWith(
                                  color: AppColors.errorColor,
                                ),
                          ),
                        ),
                      ),
                    ),
                    Gap(30 * ratio),
                    InkWell(
                      onTap: () {
                        prefs.clear();
                        authProvider.clearData();
                        Provider.of<OrderProvider>(context, listen: false)
                            .clearData();
                        Navigator.pop(context);
                        // Provider.of<PagesKeyProvider>(context, listen: false)
                        //     .setActiveKeyInitialValue();
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const MainPage(),
                            ),
                            (route) => false);
                      },
                      child: Container(
                        width: 120 * ratio,
                        height: 48 * ratio,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: AppColors.activeColor),
                        child: Center(
                          child: Text(
                            LocaleKeys.yes.tr(),
                            style: Fonts()
                                .s14w500(ratio)
                                .copyWith(color: AppColors.appWhite),
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _langDialog(double ratio) async {
    return showDialog(
      context: context,
      builder: (BuildContext context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          title: Text(
            LocaleKeys.chooseLang.tr(),
            style: Fonts().s20w600(ratio),
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                SizedBox(height: 10 * ratio),
                GestureDetector(
                  onTap: () async {
                    // Change language to Russian
                    await context
                        .setLocale(context.supportedLocales[1])
                        .then((value) {
                      Navigator.pop(context);
                      // Provider.of<PagesKeyProvider>(context, listen: false)
                      //     .setActiveKeyInitialValue();
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MainPage(),
                          ),
                          (route) => false);
                      this.setState(() {});
                    });

                    // Call function to set English as the language
                    // For simplicity, it's not implemented here
                    // You would usually have a function to change the app's language
                  },
                  child: Text(
                    LocaleKeys.russian.tr(),
                    style: Fonts().s16w400(ratio).copyWith(
                        color: context.locale.toString().contains('ru')
                            ? AppColors.activeColor
                            : null),
                  ),
                ),
                SizedBox(height: 16 * ratio),
                GestureDetector(
                  onTap: () async {
                    // Change language to Turkmen

                    await context
                        .setLocale(context.supportedLocales[2])
                        .then((value) {
                      Navigator.pop(context);
                      // Provider.of<PagesKeyProvider>(context, listen: false)
                      //     .setActiveKeyInitialValue();
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MainPage(),
                          ),
                          (route) => false);
                      this.setState(() {});
                    });

                    // Call function to set Spanish as the language
                    // For simplicity, it's not implemented here
                    // You would usually have a function to change the app's language
                  },
                  child: Text(
                    LocaleKeys.turkmen.tr(),
                    style: Fonts().s16w400(ratio).copyWith(
                        color: context.locale.toString().contains('tr')
                            ? AppColors.activeColor
                            : null),
                  ),
                ),
                // Add more languages as needed
              ],
            ),
          ),
          backgroundColor: AppColors.appWhite,
          surfaceTintColor: Colors.transparent,
        ),
      ),
    );
  }
}
