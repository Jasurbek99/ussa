import 'package:services_app/pages/subscription/subscription_page.dart';
import 'package:services_app/utils/resources.dart';

class GuestDialogContent extends StatelessWidget {
  GuestDialogContent({super.key});

  final List<Map<String, String>> rowTexts = [
    {'Usage': 'You can find details on the site here'},
    {'Account': '+993 65010101'},
    {'Payment': '7X2 / 72 manats'},
  ];
  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    var activeKey =
        Provider.of<PagesKeyProvider>(context, listen: false).activePageKey;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: List<Widget>.generate(
        3,
        (index) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Divider(),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 52 * ratio,
                  child: Text(
                    rowTexts[index].keys.toList()[0],
                    style: Fonts()
                        .s12w400(ratio)
                        .copyWith(color: AppColors.inactiveColor),
                  ),
                ),
                Gap(8 * ratio),
                Expanded(
                  child: Text(
                    rowTexts[index].entries.toList()[0].value,
                    style: Fonts().s12w500(ratio),
                  ),
                )
              ],
            ),
          ],
        ),
      )..add(
          Column(
            children: [
              const Divider(),
              Padding(
                padding: AppConstants().setTopPadding(10 * ratio),
                child: CustomButton(
                  isFilled: true,
                  label: 'Subscribe',
                  onTap: () {
                    RouterHelper().pop(context);
                    activeKey.currentState!.push(
                      RouterHelper().getRouteBuilder(
                        context,
                        const SubscriptionPage(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
    );
  }
}
