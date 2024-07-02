import 'package:flutter/scheduler.dart';
import 'package:services_app/providers/settings_provider.dart';
import 'package:services_app/utils/resources.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // final String _dialogResult = 'No result';
  late List<String> itemLabels = [];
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

  setItemLabels() {
    itemLabels = [
      AppLocalizations.of(context)!.notifications,
      AppLocalizations.of(context)!.myCards,
      AppLocalizations.of(context)!.personalInfo,
      AppLocalizations.of(context)!.subscriptions,
      AppLocalizations.of(context)!.language,
      AppLocalizations.of(context)!.aboutUs,
      AppLocalizations.of(context)!.termsAndConditions,
      AppLocalizations.of(context)!.toLogOut,
    ];
    setState(() {});
  }

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) async {
      await Future.delayed(const Duration(milliseconds: 100));
      setItemLabels();
    });

    super.initState();
  }

  String itemName(index) {
    switch (index) {
      case 0:
        return AppLocalizations.of(context)!.notifications;
      case 1:
        return AppLocalizations.of(context)!.myCards;
      case 2:
        return AppLocalizations.of(context)!.personalInfo;
      case 3:
        return AppLocalizations.of(context)!.subscriptions;
      case 4:
        return AppLocalizations.of(context)!.language;
      case 5:
        return AppLocalizations.of(context)!.aboutUs;
      case 6:
        return AppLocalizations.of(context)!.termsAndConditions;
      case 7:
        return AppLocalizations.of(context)!.toLogOut;

      default:
        return "";
    }
  }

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
          AppLocalizations.of(context)!.myAccount,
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
              SectionHeader(
                  title: AppLocalizations.of(context)!.mySubscription),
              Gap(6 * ratio),
              SubscriptionInfoWidget(
                isSubscribed: (authProvider.selfDetails != null &&
                    authProvider.selfDetails!.subscription != null),
              ),
              SectionHeader(title: AppLocalizations.of(context)!.myAccount),
              Gap(10 * ratio),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 5,
                itemBuilder: (context, index) {
                  return ProfilePageItem(
                    iconAsset: iconAssets[index],
                    label: itemName(index), //itemLabels[index],
                    onTap: index == 4
                        ? () async {
                            await _langDialog(ratio, activeKey);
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
              SectionHeader(title: AppLocalizations.of(context)!.support),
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
                            ? itemName(index + 5)
                            : AppLocalizations.of(context)!.signUp
                        : itemName(index + 5),
                    onTap: () {
                      (index + 5 == itemLabels.length - 1)
                          ? (authProvider.isLoggedIn != true)
                              ? activeKey.currentState!.push(
                                  RouterHelper().getRouteBuilder(
                                    context,
                                    pages[index + 5],
                                  ),
                                )
                              : _logOutDialog(ratio, authProvider, activeKey)
                                  .then((value) => setState(() {}))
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

  Future<void> _logOutDialog(double ratio, AuthProvider authProvider,
      GlobalKey<NavigatorState> activeKey) async {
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
                  AppLocalizations.of(context)!.logOutPreMsg,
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
                            AppLocalizations.of(context)!.no,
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
                        Provider.of<AuthProvider>(context, listen: false)
                            .clearData();
                        Provider.of<OrderProvider>(context, listen: false)
                            .clearData();
                        Navigator.pop(context);
                        // activeKey.currentState!.pushAndRemoveUntil(
                        //     RouterHelper()
                        //         .getRouteBuilder(context, const ProfilePage()),
                        //     (route) => route.isFirst);
                      },
                      child: Container(
                        width: 120 * ratio,
                        height: 48 * ratio,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: AppColors.activeColor),
                        child: Center(
                          child: Text(
                            AppLocalizations.of(context)!.yes,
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

  Future<void> _langDialog(
      double ratio, GlobalKey<NavigatorState> activeKey) async {
    return showDialog(
      context: context,
      builder: (BuildContext context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          title: Text(
            AppLocalizations.of(context)!.chooseLang,
            style: Fonts().s20w600(ratio),
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                SizedBox(height: 10 * ratio),
                GestureDetector(
                  onTap: () {
                    // Change language to Russian
                    Provider.of<SettingsProvider>(context, listen: false)
                        .changeLanguage("ru")
                        .then((value) {
                      Navigator.pop(context);
                      // activeKey.currentState!.pushAndRemoveUntil(
                      //     RouterHelper()
                      //         .getRouteBuilder(context, const ProfilePage()),
                      //     (route) => route.isFirst);
                    }).then(
                      (value) {
                        setState(
                          () {
                            setItemLabels();
                          },
                        );
                      },
                    );
                  },
                  child: Text(
                    AppLocalizations.of(context)!.russian,
                    style: Fonts().s16w400(ratio).copyWith(
                        color: Provider.of<SettingsProvider>(context,
                                        listen: false)
                                    .localeCode ==
                                'ru'
                            ? AppColors.activeColor
                            : null),
                  ),
                ),
                SizedBox(height: 16 * ratio),
                GestureDetector(
                  onTap: () {
                    // Change language to Turkmen
                    Provider.of<SettingsProvider>(context, listen: false)
                        .changeLanguage("tr")
                        .then((value) {
                      Navigator.pop(context);
                      // activeKey.currentState!.pushAndRemoveUntil(
                      //     RouterHelper()
                      //         .getRouteBuilder(context, const ProfilePage()),
                      //     (route) => route.isFirst);
                    });
                    setState(
                      () {
                        setItemLabels();
                      },
                    );
                  },
                  child: Text(
                    AppLocalizations.of(context)!.turkmen,
                    style: Fonts().s16w400(ratio).copyWith(
                        color: Provider.of<SettingsProvider>(context,
                                        listen: false)
                                    .localeCode ==
                                ('tr')
                            ? AppColors.activeColor
                            : null),
                  ),
                ),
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
