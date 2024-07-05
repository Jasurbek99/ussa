import 'package:services_app/providers/selection_provider.dart';
import 'package:services_app/providers/settings_provider.dart';
import 'package:services_app/utils/resources.dart';

class SubServicesPage extends StatefulWidget {
  const SubServicesPage({
    super.key,
    required this.subServices,
    required this.parentId,
  });
  final List<SubServiceModel> subServices;
  final int parentId;

  @override
  State<SubServicesPage> createState() => _SubServicesPageState();
}

class _SubServicesPageState extends State<SubServicesPage> {
  @override
  void initState() {
    super.initState();
    Provider.of<SelectionProvider>(context, listen: false).clearData();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    var activeKey = context.read<PagesKeyProvider>().activePageKey;
    var langCode =
        Provider.of<SettingsProvider>(context, listen: false).localeCode == 'tr'
            ? 'tk'
            : Provider.of<SettingsProvider>(context, listen: false).localeCode;
    ;
    final selectionProvider = context.read<SelectionProvider>();
    return Scaffold(
      backgroundColor: AppColors.appWhite,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(55 * ratio),
        child: CustomAppBar(
          activeKey: activeKey,
          backgorundColor: AppColors.appWhite,
          title: AppLocalizations.of(context)!.subServices,
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ListView.builder(
            shrinkWrap: true,
            itemCount: widget.subServices.length,
            itemBuilder: (context, index) {
              return Consumer<SelectionProvider>(
                builder: (context, selectionProvider, child) {
                  bool isSelected = selectionProvider.selectedItems
                      .contains(widget.subServices[index].id);
                  return GestureDetector(
                    onTap: () {
                      selectionProvider
                          .toggleSelection(widget.subServices[index].id);
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          vertical: 5, horizontal: 10),
                      padding: EdgeInsets.all(15 * ratio),
                      decoration: BoxDecoration(
                        color:
                            isSelected ? AppColors.activeColor : Colors.white,
                        border: Border.all(color: AppColors.greyBorder),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 50 * ratio,
                            height: 50 * ratio,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                widget.subServices[index].image ??
                                    AppConstants.testImageAsset,
                              ),
                            ),
                          ),
                          Gap(20 * ratio),
                          Expanded(
                            child: Text(
                              widget.subServices[index].title[langCode],
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                              style: Fonts().s16w500(ratio).copyWith(
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
          Padding(
            padding: AppConstants().setVPadding(14 * ratio),
            child: CustomButton(
              isFilled: true,
              label: AppLocalizations.of(context)!.toContinue,
              onTap: () {
                List<int> serviceIds = selectionProvider.selectedItems;
                if (!serviceIds.contains(widget.parentId)) {
                  serviceIds.add(widget.parentId);
                }
                log(serviceIds.toString());
                activeKey.currentState!.pushReplacement(
                  RouterHelper().getRouteBuilder(
                    context,
                    CreateOrderPage(serviceIds: serviceIds),
                  ),
                );
              },
              canTap: true,
            ),
          )
        ],
      ),
    );
  }
}
