import 'package:services_app/utils/resources.dart';
import 'package:services_app/widgets/table_calendar.dart';

class TimeSettingPage extends StatefulWidget {
  const TimeSettingPage({super.key});

  @override
  State<TimeSettingPage> createState() => _TimeSettingPageState();
}

class _TimeSettingPageState extends State<TimeSettingPage> {
  int workDuration = 0;
  int selectedHour = DateTime.now().hour + 1;
  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    var activeKey = context.read<PagesKeyProvider>().activePageKey;
    return Scaffold(
      backgroundColor: AppColors.appWhite,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(55 * ratio),
        child: CustomAppBar(
          activeKey: activeKey,
          backgorundColor: AppColors.appWhite,
          title: 'Order details',
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: AppConstants().setHPadding(20 * ratio),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Select the date',
                style: Fonts().s15w600(ratio),
              ),
              Gap(5 * ratio),
              Container(
                width: double.infinity,
                // height: 312 * ratio,
                decoration: BoxDecoration(
                  color: const Color(0xffEFF4F9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(
                  child: CustomCalendar(),
                ),
              ),
              Gap(20 * ratio),
              HourSettingWidget(
                decrement: () {
                  setState(() {
                    if (workDuration > 0) {
                      workDuration--;
                    }
                  });
                },
                hour: workDuration,
                increment: () {
                  setState(() {
                    if (workDuration < 5) {
                      workDuration++;
                    }
                  });
                },
              ),
              Gap(20 * ratio),
              Text(
                'Arriving time',
                style: Fonts().s15w600(ratio),
              ),
              Gap(10 * ratio),
              SizedBox(
                height: 38 * ratio,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    var hour = selectedHour + index;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                      },
                      child: HourTile(
                        hour: hour,
                        isSelected: selectedIndex == null
                            ? false
                            : selectedIndex == index,
                      ),
                    );
                  },
                ),
              ),
              Gap(20 * ratio),
              CustomButton(
                isFilled: true,
                label: 'Next',
                onTap: () {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) {
                      Future.delayed(const Duration(seconds: 1), () {
                        RouterHelper().pop(context);
                        activeKey.currentState!
                            .push(RouterHelper().getRouteBuilder(
                          context,
                          const ConfirmOrderPage(),
                        ));
                      });
                      return const AlertDialog(
                        content: AnimatedLoader(text: 'Please wait...'),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
