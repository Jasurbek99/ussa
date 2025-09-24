import 'package:services_app/utils/resources.dart';

class ServiceCard extends StatelessWidget {
  const ServiceCard({
    super.key,
    required this.imageAsset,
    required this.title,
    required this.onTap,
  });
  final String imageAsset;
  final String title;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Padding(
      padding: AppConstants().setSymPadding(4 * ratio, 4 * ratio),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: const BoxDecoration(
            // borderRadius: BorderRadius.circular(16 * ratio),
            color: AppColors.appWhite,
            // boxShadow: [
            //   BoxShadow(
            //     color: AppColors.appBlack.withOpacity(.25),
            //     blurRadius: 2,
            //     spreadRadius: 0,
            //     offset: const Offset(0, 2),
            //   ),
            // ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: double.infinity,
                height: 170 * ratio,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16 * ratio),
                  child: Image.network(
                    imageAsset,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.no_photography_outlined),
                  ),
                ),
              ),
              Padding(
                padding: AppConstants().setLeftPadding(5 * ratio),
                child: Text(
                  title,
                  style: Fonts().s20w500(ratio),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
