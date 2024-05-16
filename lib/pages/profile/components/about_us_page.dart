// import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

import 'package:services_app/utils/resources.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // var document =
    //     '''<body>Hello world! <a href="www.html5rocks.com">HTML5 rocks!''';
    final ratio = AppConstants().getRatio(context);
    var activeKey = context.read<PagesKeyProvider>().activePageKey;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(40 * ratio),
        child: CustomAppBar(
            activeKey: activeKey, backgorundColor: AppColors.appWhite),
      ),
      body: Padding(
        padding: AppConstants().setSymPadding(20 * ratio, 12 * ratio),
        // child: HtmlWidget(document),
      ),
    );
  }
}
