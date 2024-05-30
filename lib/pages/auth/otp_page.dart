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
  void dispose() {
    Provider.of<AuthProvider>(context, listen: false).clearControllers();
    super.dispose();
  }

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
        phoneNumber: widget.phoneNumber,
        isAuth: true,
      ),
    );
  }
}
