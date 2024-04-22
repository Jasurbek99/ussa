import 'package:services_app/pages/orders/components/time_settings_page.dart';
import 'package:services_app/pages/payment/components/method_tile.dart';
import 'package:services_app/utils/resources.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int? selectedCartIndex;
  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    var activeKey = context.read<PagesKeyProvider>().activePageKey;

    return Consumer<PaymentMethodProvider>(
      builder: (context, provider, child) => Scaffold(
        backgroundColor: AppColors.appWhite,
        appBar: AppBar(
          actions: [
            IconButton(
              onPressed: () {
                activeKey.currentState!.push(
                  RouterHelper().getRouteBuilder(
                    context,
                    const AddPaymentMethodScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.add),
            ),
          ],
        ),
        body: provider.methods.isEmpty
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Row(),
                  SvgPicture.asset(
                    'assets/icons/offline_image.svg',
                    width: 340 * ratio,
                    height: 250 * ratio,
                  ),
                  Gap(10 * ratio),
                  Text(
                    'Kart ýok',
                    style: Fonts().s18w500(ratio),
                  ),
                ],
              )
            : Padding(
                padding: AppConstants().setSymPadding(10 * ratio, 20 * ratio),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ListView.builder(
                      shrinkWrap: true,
                      itemCount: provider.methods.length,
                      itemBuilder: (context, index) => GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedCartIndex = index;
                          });
                        },
                        child: MethodTile(
                          method: provider.methods[index],
                          isSelected: selectedCartIndex == index,
                        ),
                      ),
                    ),
                    Padding(
                      padding: AppConstants().setBottomPadding(30 * ratio),
                      child: CustomButton(
                        isFilled: true,
                        label: 'Dowam et',
                        onTap: () {
                          if (selectedCartIndex != null) {
                            Provider.of<SubscriptionProvider>(context,
                                    listen: false)
                                .buySubscription();
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (context) {
                                Future.delayed(
                                    const Duration(milliseconds: 500), () {
                                  RouterHelper().pop(context);
                                  activeKey.currentState!.pop(context);
                                  activeKey.currentState!.pop(context);
                                  activeKey.currentState!.push(
                                    RouterHelper().getRouteBuilder(
                                      context,
                                      const TimeSettingPage(),
                                    ),
                                  );
                                });
                                return const AlertDialog(
                                  content:
                                      AnimatedLoader(text: 'Please wait...'),
                                );
                              },
                            );
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
