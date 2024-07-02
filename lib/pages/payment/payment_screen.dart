import 'package:services_app/pages/payment/confirm_payment_screen.dart';
import 'package:services_app/utils/resources.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({
    super.key,
    this.subscriptionId,
  });
  final int? subscriptionId;

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int? selectedCartIndex;

  @override
  void initState() {
    super.initState();
    getData();
  }

  getData() async {
    Provider.of<PaymentMethodProvider>(context, listen: false).getMethods();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    var activeKey = context.read<PagesKeyProvider>().activePageKey;

    return Consumer<PaymentMethodProvider>(
      builder: (context, provider, child) => Scaffold(
        backgroundColor: AppColors.orderBackground,
        appBar: AppBar(
          backgroundColor: AppColors.appWhite,
          title: Text(AppLocalizations.of(context)!.myCards),
          actions: [
            // IconButton(
            //   onPressed: () {
            //     setState(() {
            //       provider.methods.clear();
            //     });
            //   },
            //   icon: const Icon(Icons.delete),
            // ),
            IconButton(
              onPressed: () {
                log('add payment tapped');
                // log(activeKey.currentState.toString());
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
                    width: 300 * ratio,
                    height: 210 * ratio,
                  ),
                  Gap(10 * ratio),
                  Text(
                    AppLocalizations.of(context)!.noCard,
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
                      itemBuilder: (context, index) {
                        log(provider.methods[index].bankType.toString());
                        return GestureDetector(
                          onTap: widget.subscriptionId == null
                              ? () {}
                              : () {
                                  setState(() {
                                    selectedCartIndex = index;
                                  });
                                },
                          child: MethodTile(
                            method: provider.methods[index],
                            isSelected: selectedCartIndex == index,
                          ),
                        );
                      },
                    ),
                    widget.subscriptionId != null
                        ? Padding(
                            padding:
                                AppConstants().setBottomPadding(30 * ratio),
                            child: CustomButton(
                              isFilled: true,
                              label: AppLocalizations.of(context)!.toContinue,
                              onTap: () {
                                if (selectedCartIndex != null) {
                                  showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (context) {
                                      Provider.of<SubscriptionProvider>(context,
                                              listen: false)
                                          .buySubscription(
                                        widget.subscriptionId!,
                                        provider.methods[selectedCartIndex!],
                                      )
                                          .then((response) {
                                        RouterHelper().pop(context);
                                        if (response != null) {
                                          if (response.statusCode == 200) {
                                            log('mdId: ${response.data['md_order']}');
                                            activeKey.currentState!
                                                .pushReplacement(
                                              RouterHelper().getRouteBuilder(
                                                context,
                                                ConfirmPaymentScreen(
                                                  subscriptionId:
                                                      widget.subscriptionId!,
                                                  mdId:
                                                      response.data['md_order'],
                                                ),
                                              ),
                                            );
                                          }
                                        }
                                      });
                                      return AlertDialog(
                                        content: AnimatedLoader(
                                            text: AppLocalizations.of(context)!
                                                .onProcess),
                                      );
                                    },
                                  );
                                }
                              },
                              canTap: !(selectedCartIndex == null),
                            ),
                          )
                        : const SizedBox(),
                  ],
                ),
              ),
      ),
    );
  }
}
