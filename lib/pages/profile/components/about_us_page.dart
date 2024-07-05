import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:services_app/providers/settings_provider.dart';
import 'package:services_app/utils/resources.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // var document =
    //     '''<body>Hello world! <a href="www.html5rocks.com">HTML5 rocks!''';
    final ratio = AppConstants().getRatio(context);
    // var activeKey = context.read<PagesKeyProvider>().activePageKey;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.appWhite,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(
          AppLocalizations.of(context)!.aboutUs,
          style: Fonts().s20w500(ratio),
        ),
      ),
      backgroundColor: AppColors.appWhite,
      body: Padding(
        padding: AppConstants().setHPadding(20 * ratio),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Gap(10 * ratio),
              HtmlWidget(Provider.of<SubscriptionProvider>(context)
                      .getAboutUsText(
                          Provider.of<SettingsProvider>(context, listen: false)
                              .localeCode)
                  //aboutUs['tk'] ?? "",
                  ),
              Gap(20 * ratio),
            ],
          ),
        ),
      ),
    );
  }
}
