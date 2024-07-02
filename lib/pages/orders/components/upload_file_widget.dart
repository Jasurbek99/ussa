import 'package:dotted_border/dotted_border.dart';
import 'package:services_app/utils/resources.dart';

class UploadFileWidget extends StatelessWidget {
  final Function() getFromGallery;
  final Function() getFromCamera;
  const UploadFileWidget({
    super.key,
    required this.getFromGallery,
    required this.getFromCamera,
  });

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    // var activeKey = context.read<PagesKeyProvider>().activePageKey;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(),
        Container(
          height: 210 * ratio,
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.activeColor),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Padding(
            padding: AppConstants().setSymPadding(24 * ratio, 24 * ratio),
            child: Column(
              children: [
                Gap(20 * ratio),
                InkWell(
                  onTap: getFromGallery,
                  child: DottedBorder(
                    borderType: BorderType.RRect,
                    color: AppColors.dashBorder,
                    radius: const Radius.circular(12),
                    dashPattern: const [5, 5],
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12 * ratio),
                      child: SizedBox(
                        width: double.infinity,
                        height: 110 * ratio,
                        child: const Center(
                          child: Icon(
                            Icons.upload_file,
                            size: 24,
                            color: AppColors.activeColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
        Gap(10 * ratio),
        GestureDetector(
          onTap: getFromCamera,
          child: Container(
            width: 334 * ratio,
            height: 50 * ratio,
            decoration: BoxDecoration(
              color: AppColors.activeColor.withOpacity(.2),
              borderRadius: BorderRadius.circular(10 * ratio),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.camera_alt_outlined,
                  color: AppColors.activeColor,
                ),
                Gap(5 * ratio),
                Text(
                  AppLocalizations.of(context)!.capturePhoto,
                  style: Fonts()
                      .s14w400(ratio)
                      .copyWith(color: AppColors.activeColor),
                ),
              ],
            ),
          ),
        ),
        Gap(20 * ratio),
      ],
    );
  }
}
