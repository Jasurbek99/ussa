import 'package:services_app/utils/resources.dart';

class BottomNavBar extends StatelessWidget {
  final Function(int)? onTap;
  final int currentIndex;

  const BottomNavBar({
    super.key,
    required this.onTap,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    var ratio = AppConstants().getRatio(context);
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.greyBorder),
        ),
      ),
      child: BottomNavigationBar(
        // showSelectedLabels: true,

        selectedItemColor: AppColors.activeColor,
        selectedLabelStyle: Fonts().s12w500(ratio),
        unselectedLabelStyle: Fonts().s12w500(ratio),
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.appWhite,
        elevation: 0,
        currentIndex: currentIndex,
        onTap: onTap,
        items: [
          bottomNavBarItem(
            AppLocalizations.of(context)!.homePage,
            'assets/icons/bottom_nav_bar/home_icon.svg',
            0,
          ),
          bottomNavBarItem(
            AppLocalizations.of(context)!.orders,
            'assets/icons/bottom_nav_bar/orders_icon.svg',
            1,
          ),
          bottomNavBarItem(
            AppLocalizations.of(context)!.profile,
            'assets/icons/bottom_nav_bar/profile_ic.svg',
            2,
          ),
        ],
      ),
    );
  }

  BottomNavigationBarItem bottomNavBarItem(
      String label, String assetName, int index) {
    return BottomNavigationBarItem(
      label: label,
      icon: SvgPicture.asset(
        assetName,
        // ignore: deprecated_member_use
        color: currentIndex == index ? AppColors.activeColor : null,
      ),
    );
  }
}
