import 'package:services_app/pages/auth/components/otp_widget.dart';
import 'package:services_app/utils/resources.dart';

class OtpPage extends StatefulWidget {
  const OtpPage({
    super.key,
    required this.phoneNumber,
  });
  final String phoneNumber;

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  int activeIndex = 0;
  @override
  Widget build(BuildContext context) {
    // final ratio = AppConstants().getRatio(context);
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
        phoenNumber: widget.phoneNumber,
        isLogin: false,
      ),
    );
  }
}
