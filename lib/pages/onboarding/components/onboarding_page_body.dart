import 'package:easy_localization/easy_localization.dart';
import 'package:services_app/utils/resources.dart';

class OnboardingPageBody extends StatefulWidget {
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
  State<OnboardingPageBody> createState() => _OnboardingPageBodyState();
}

class _OnboardingPageBodyState extends State<OnboardingPageBody> {
  String? langValue = 'Türkmen';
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
                  widget.imageAsset,
                ),
              ],
            ),
          ),
          Gap(40 * ratio),
          SizedBox(
            height: 110 * ratio,
            child: Text(
              widget.text,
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
                widget.pageIndex == 0
                    ? Padding(
                        padding: AppConstants().setBottomPadding(50 * ratio),
                        child: SizedBox(
                          // decoration: BoxDecoration(border: Border.all()),
                          width: 93 * ratio,
                          height: 30 * ratio,
                          child: DropdownButton<String>(
                            value: langValue,
                            onChanged: (value) {
                              setState(() {
                                langValue = value;
                                if (langValue == 'Türkmen') {
                                  context
                                      .setLocale(context.supportedLocales[2]);
                                }
                                if (langValue == 'Russian') {
                                  context
                                      .setLocale(context.supportedLocales[1]);
                                }
                              });
                            },
                            icon: const Icon(
                              Icons.keyboard_arrow_down,
                              color: AppColors.activeColor,
                            ),
                            underline: const SizedBox(),
                            isExpanded: true,
                            items: [
                              DropdownMenuItem(
                                value: 'Türkmen',
                                child: Text(
                                  'Türkmen',
                                  style: Fonts()
                                      .s16w400(ratio)
                                      .copyWith(color: AppColors.activeColor),
                                ),
                              ),
                              DropdownMenuItem(
                                value: 'Russian',
                                child: Text(
                                  'Russian',
                                  style: Fonts()
                                      .s16w400(ratio)
                                      .copyWith(color: AppColors.activeColor),
                                ),
                              ),
                            ],
                          ),
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //   children: [
                          //     Padding(
                          //       padding:
                          //           AppConstants().setLeftPadding(2 * ratio),
                          //       child: const Text('Turkmen'),
                          //     ),
                          //     const Icon(Icons.keyboard_arrow_down)
                          //   ],
                          // ),
                        ),
                      )
                    : const SizedBox(),
                PageIndicator(
                  currentIndex: widget.pageIndex,
                  totalPages: widget.totalPage,
                ),
                Gap(60 * ratio),
                CustomButton(
                  isFilled: true,
                  label: AppLocalizations.of(context)!.toContinue,
                  onTap: widget.onTap,
                  canTap: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
