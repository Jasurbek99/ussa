import 'package:services_app/pages/profile/components/update_user_data_page.dart';
import 'package:services_app/utils/resources.dart';

class PersonalInfoPage extends StatefulWidget {
  const PersonalInfoPage({super.key});

  @override
  State<PersonalInfoPage> createState() => _PersonalInfoPageState();
}

class _PersonalInfoPageState extends State<PersonalInfoPage> {
  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    final authProvider = context.read<AuthProvider>();
    var activeKey = context.read<PagesKeyProvider>().activePageKey;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.appWhite,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(
          AppLocalizations.of(context)!.personalInfo,
          style: Fonts().s20w500(ratio),
        ),
        actions: authProvider.isLoggedIn == true
            ? [
                IconButton(
                  onPressed: () {
                    activeKey.currentState!.push(
                      RouterHelper().getRouteBuilder(
                        context,
                        const UpdateUserDataPage(),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.change_circle_outlined,
                    color: AppColors.activeColor,
                  ),
                ),
              ]
            : null,
      ),
      backgroundColor: AppColors.appWhite,
      body: authProvider.isLoggedIn != true
          ? Column(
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
                  AppLocalizations.of(context)!.noAccount,
                  style: Fonts().s18w500(ratio),
                ),
              ],
            )
          : Column(
              children: [
                PersonalInfoTile(
                  ratio: ratio,
                  label:
                      AppLocalizations.of(context)!.phoneNumber.toUpperCase(),
                  text: authProvider.selfDetails!.phone,
                  isPhone: true,
                ),
                Gap(20 * ratio),
                PersonalInfoTile(
                  ratio: ratio,
                  label: AppLocalizations.of(context)!.fullName.toUpperCase(),
                  text: authProvider.selfDetails!.name,
                ),
                Gap(20 * ratio),
                PersonalInfoTile(
                  ratio: ratio,
                  label: AppLocalizations.of(context)!.address.toUpperCase(),
                  text: authProvider.selfDetails!.address,
                ),
              ],
            ),
    );
  }
}

class PersonalInfoTile extends StatelessWidget {
  const PersonalInfoTile({
    super.key,
    required this.ratio,
    required this.label,
    required this.text,
    this.isPhone = false,
  });

  final double ratio;
  final String label;
  final String text;
  final bool isPhone;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppConstants().setHPadding(20 * ratio),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Fonts().s12w400(ratio),
          ),
          Gap(6 * ratio),
          Container(
            height: 48 * ratio,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.smsCodeContainer,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Padding(
              padding: AppConstants().setSymPadding(15 * ratio, 12 * ratio),
              child: Text(
                isPhone ? '+993$text' : text,
                style: Fonts().s14w500(ratio),
              ),
            ),
          )
        ],
      ),
    );
  }
}
