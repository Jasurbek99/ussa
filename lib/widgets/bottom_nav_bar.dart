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
    return BottomNavigationBar(
      // showSelectedLabels: true,
      selectedItemColor: AppColors.activeColor,
      selectedLabelStyle: Fonts().s12w500(ratio),
      unselectedLabelStyle: Fonts().s12w500(ratio),
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppColors.bottomNavBarBackground,
      elevation: 0,
      currentIndex: currentIndex,
      onTap: onTap,
      items: [
        bottomNavBarItem('Baş sahypa', 'assets/icons/home_icon.png', 0),
        bottomNavBarItem('Sargytlar', 'assets/icons/orders_icon.png', 1),
        bottomNavBarItem('Hasabym', 'assets/icons/profile_icon.png', 2),
      ],
    );
  }

  BottomNavigationBarItem bottomNavBarItem(
      String label, String assetName, int index) {
    return BottomNavigationBarItem(
      label: label,
      icon: Image.asset(
        assetName,
        color: currentIndex == index ? AppColors.activeColor : null,
      ),
    );
  }
}
