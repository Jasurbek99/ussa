import 'package:services_app/utils/resources.dart';

class ConfirmPaymentScreen extends StatefulWidget {
  const ConfirmPaymentScreen({
    super.key,
    required this.subscriptionId,
    required this.mdId,
  });
  final int subscriptionId;
  final String mdId; // from backend

  @override
  State<ConfirmPaymentScreen> createState() => _ConfirmPaymentScreenState();
}

class _ConfirmPaymentScreenState extends State<ConfirmPaymentScreen> {
  @override
  Widget build(BuildContext context) {
    var activeKey = context.read<PagesKeyProvider>().activePageKey;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.appWhite,
        toolbarHeight: 80,
        automaticallyImplyLeading: false,
        flexibleSpace: CustomAppBar(
          activeKey: activeKey,
          backgorundColor: AppColors.appWhite,
        ),
      ),
      body: OtpVerification(
        phoenNumber: '',
        subscriptionId: widget.subscriptionId,
        mdId: widget.mdId,
        isAuth: false,
      ),
    );
  }
}
