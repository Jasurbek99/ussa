import 'package:services_app/utils/resources.dart';

class PageIndicator extends StatelessWidget {
  const PageIndicator({
    super.key,
    required this.currentIndex,
    required this.totalPages,
  });
  final int currentIndex;
  final int totalPages;

  @override
  Widget build(BuildContext context) {
    var ratio = AppConstants().getRatio(context);
    return AnimatedContainer(
      duration: const Duration(seconds: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(totalPages, (index) {
          return index != currentIndex
              ? Padding(
                  padding: AppConstants().setHPadding(3 * ratio),
                  child: Container(
                    width: 8 * ratio,
                    height: 8 * ratio,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.inactiveColor,
                    ),
                  ),
                )
              : Container(
                  height: 8 * ratio,
                  width: 50 * ratio,
                  decoration: BoxDecoration(
                    color: AppColors.activeColor,
                    borderRadius: BorderRadius.circular(4 * ratio),
                  ),
                );
        }),
      ),
    );
  }
}
