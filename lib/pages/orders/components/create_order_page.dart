import 'package:intl/date_symbol_data_local.dart';
import 'package:services_app/providers/settings_provider.dart';
import 'package:services_app/utils/notification_services.dart';
import 'package:services_app/utils/resources.dart';

class CreateOrderPage extends StatefulWidget {
  const CreateOrderPage({
    super.key,
    required this.serviceIds,
  });
  final List<int> serviceIds;

  @override
  State<CreateOrderPage> createState() => _CreateOrderPageState();
}

class _CreateOrderPageState extends State<CreateOrderPage> {
  int hour = DateTime.now().hour + 1;
  int selectedHour = DateTime.now().hour + 1;
  int? selectedIndex = 0;
  final ImagePicker picker = ImagePicker();
  File? pickedFile;
  List<File> pickedFiles = [];
  DateTime focusedDay = DateTime.now();
  DateTime? selectedDay;
  TextEditingController description = TextEditingController();

  final NotificationServices _notificationServices = NotificationServices();

  Future<void> getFromGallery() async {
    final image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        pickedFile = File(image!.path);
        pickedFiles.add(pickedFile!);
      });
    }
  }

  getFromCamera() async {
    final XFile? photo = await picker.pickImage(source: ImageSource.camera);
    setState(() {
      pickedFile = File(photo!.path);
      pickedFiles.add(pickedFile!);
    });
  }

  @override
  void initState() {
    _notificationServices.isRefreshToken();
    _notificationServices.getToken().then((value) => log(value.toString()));
    initializeDateFormatting();
    super.initState();
  }

  void showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      barrierDismissible:
          false, // Prevent dismissing the dialog by tapping outside
      builder: (BuildContext context) {
        Future.delayed(const Duration(seconds: 1), () {
          Navigator.of(context).pop(true);
        });
        return AlertDialog(
          title: Row(
            children: [
              const Icon(Icons.error, color: Colors.red),
              const SizedBox(width: 10),
              Text(
                message,
                style: Fonts.s13w400,
              ),
            ],
          ),
          // content: Text(message),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    var activeKey = context.read<PagesKeyProvider>().activePageKey;
    final provider = context.read<OrderProvider>();
    final authProvider = context.read<AuthProvider>();
    return Scaffold(
      backgroundColor: AppColors.appWhite,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(55 * ratio),
        child: CustomAppBar(
          isNav: true,
          activeKey: activeKey,
          backgorundColor: AppColors.appWhite,
          title: AppLocalizations.of(context)!.orderDetails,
        ),
      ),
      body: provider.isOnProcess
          ? Center(
              child:
                  AnimatedLoader(text: AppLocalizations.of(context)!.onProcess),
            )
          : SingleChildScrollView(
              child: Padding(
                padding: AppConstants().setHPadding(20 * ratio),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.description,
                      style: Fonts().s15w600(ratio),
                    ),
                    TextField(
                      controller: description,
                      maxLines: 3,
                      style: Fonts().s14w400(ratio),
                      decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(13),
                          borderSide:
                              const BorderSide(color: AppColors.activeColor),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(13),
                          borderSide:
                              const BorderSide(color: AppColors.activeColor),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 12),
                        hintText: AppLocalizations.of(context)!.description,
                        hintStyle: Fonts().s14w400(ratio),
                      ),
                    ),
                    Gap(5 * ratio),
                    Text(
                      AppLocalizations.of(context)!.chooseDate,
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
                      child: Center(
                        child: CustomCalendar(
                          onDateSelected: (selected) {
                            setState(() {
                              selectedDay = selected;
                            });
                          },
                        ),
                      ),
                    ),
                    Gap(20 * ratio),
                    Text(
                      AppLocalizations.of(context)!.arrivingTime,
                      style: Fonts().s15w600(ratio),
                    ),
                    Gap(10 * ratio),
                    SizedBox(
                      height: 38 * ratio,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 24,
                        itemBuilder: (context, index) {
                          var h = hour + index;
                          if (h > 23) {
                            h = h % 24;
                          }
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                                selectedHour = h;
                              });
                            },
                            child: HourTile(
                              hour: h,
                              isSelected: selectedIndex == null
                                  ? false
                                  : selectedIndex == index,
                            ),
                          );
                        },
                      ),
                    ),
                    Gap(20 * ratio),
                    UploadFileWidget(
                      getFromGallery: getFromGallery,
                      getFromCamera: getFromCamera,
                    ),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: pickedFiles.length,
                      itemBuilder: (context, index) => PickedImageTile(
                        file: pickedFiles[index],
                        deleteFile: () {
                          setState(() {
                            pickedFiles.removeAt(index);
                          });
                        },
                      ),
                    ),
                    Gap(20 * ratio),
                    CustomButton(
                      isFilled: true,
                      label: AppLocalizations.of(context)!.toContinue,
                      onTap: () async {
                        String formattedMonth =
                            (selectedDay?.month ?? DateTime.now().month)
                                .toString()
                                .padLeft(2, '0');
                        String formattedDay =
                            (selectedDay?.day ?? DateTime.now().day)
                                .toString()
                                .padLeft(2, '0');
                        String formattedDate =
                            "${selectedDay?.year ?? DateTime.now().year}-$formattedMonth-$formattedDay";

                        log(formattedDate);
                        var newOrder = NewOrderModel(
                            userId: authProvider.selfDetails!.id,
                            address: authProvider.selfDetails!.address,
                            services: widget.serviceIds,
                            formattedDate: formattedDate,
                            time: selectedHour,
                            description: description.text,
                            keyWord: 'keyWord');
                        bool b =
                            await provider.createOrder(newOrder, pickedFiles);
                        if (b) {
                          _showSuccesDialog(context, ratio);
                          Future.delayed(const Duration(seconds: 1), () {
                            Navigator.of(context).pop();
                            Navigator.of(context).pop();
                          });
                        } else {
                          Map<String, dynamic>? mess = provider.errorMessage;
                          String s = "";
                          if (Provider.of<SettingsProvider>(context,
                                      listen: false)
                                  .localeCode ==
                              "tr") {
                            s = mess?['tk'] ?? "";
                          } else {
                            s = mess?['ru'] ?? "";
                          }

                          showErrorDialog(context, s);
                        }
                      },
                      canTap: true,
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  void _showSuccesDialog(
    BuildContext context,
    double ratio,
  ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18.0),
          ),
          child: Container(
            width: 335,
            height: 190,
            decoration: BoxDecoration(
              color: AppColors.appWhite,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Gap(30 * ratio),
                Container(
                  width: 80 * ratio,
                  height: 80 * ratio,
                  decoration: const BoxDecoration(
                    color: AppColors.activeColor,
                    shape: BoxShape.circle,
                  ),
                  child: SizedBox(
                      height: 30 * ratio,
                      width: 30 * ratio,
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 50,
                      )),
                ),
                SizedBox(height: 16.0 * ratio),
                Text(
                  AppLocalizations.of(context)!.successMessage,
                  textAlign: TextAlign.center,
                  style: Fonts().s16w500(ratio),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
