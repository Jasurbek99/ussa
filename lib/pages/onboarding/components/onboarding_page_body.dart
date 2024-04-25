import 'package:services_app/utils/resources.dart';

class OnboardingPageBody extends StatelessWidget {
  const OnboardingPageBody({
    super.key,
    required this.imageAsset,
    required this.text,
    required this.pageIndex,
    required this.totalPage,
    required this.onTap,
  });
  final String imageAsset;
  final String text;
  final int pageIndex;
  final int totalPage;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10 * ratio),
      child: Column(
        children: [
          SizedBox(
            height: 360 * ratio,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SvgPicture.asset(
                  imageAsset,
                ),
              ],
            ),
          ),
          Gap(40 * ratio),
          SizedBox(
            height: 110 * ratio,
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: Fonts()
                  .s18w400(ratio)
                  .copyWith(color: AppColors.onboardingText),
            ),
          ),
          Gap(30 * ratio),
          SizedBox(
            height: 200 * ratio,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                pageIndex == 0
                    ? Padding(
                        padding: AppConstants().setBottomPadding(50 * ratio),
                        child: Container(
                          decoration: BoxDecoration(border: Border.all()),
                          width: 102 * ratio,
                          height: 30 * ratio,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding:
                                    AppConstants().setLeftPadding(2 * ratio),
                                child: const Text('Turkmen'),
                              ),
                              const Icon(Icons.keyboard_arrow_down)
                            ],
                          ),
                        ),
                      )
                    : const SizedBox(),
                PageIndicator(
                  currentIndex: pageIndex,
                  totalPages: totalPage,
                ),
                Gap(60 * ratio),
                CustomButton(
                  isFilled: true,
                  label: 'Dowam et',
                  onTap: onTap,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
