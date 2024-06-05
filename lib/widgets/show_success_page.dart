import 'package:services_app/utils/resources.dart';

class ShowSuccessPage extends StatelessWidget {
  final String successMessage;
  final String buttonLabel;
  const ShowSuccessPage({
    super.key,
    required this.successMessage,
    required this.buttonLabel,
  });

  @override
  Widget build(BuildContext context) {
    var activeKey = context.read<PagesKeyProvider>().activePageKey;
    final ratio = AppConstants().getRatio(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Gap(200 * ratio),
            const Row(),
            SvgPicture.asset(
              'assets/icons/success_image.svg',
              width: 300 * ratio,
              height: 210,
            ),
            Gap(20 * ratio),
            Text(
              successMessage,
              style: Fonts().s18w700(ratio),
              textAlign: TextAlign.center,
            ),
            Gap(20 * ratio),
            CustomButton(
              isFilled: true,
              label: buttonLabel,
              onTap: () {
                activeKey.currentState!.pop();
              },
              canTap: true,
            ),
          ],
        ),
      ),
    );
  }
}
