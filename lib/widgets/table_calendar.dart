import 'package:services_app/utils/resources.dart';

class CustomCalendar extends StatefulWidget {
  const CustomCalendar({
    super.key,
    this.onDateSelected,
  });
  final ValueChanged<DateTime>? onDateSelected;

  @override
  State<CustomCalendar> createState() => CustomCalendarState();
}

class CustomCalendarState extends State<CustomCalendar> {
  DateTime focusedDate = DateTime.now();
  DateTime? selectedDate;
  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Builder(
      builder: (context) {
        Locale calendarLocale = const Locale('ru', "RU");
        return TableCalendar(
          locale: calendarLocale.languageCode,
          startingDayOfWeek: StartingDayOfWeek.monday,
          firstDay: DateTime.utc(2020, 1, 1),
          lastDay: DateTime.utc(2030, 12, 31),
          focusedDay: focusedDate,
          calendarFormat: CalendarFormat.week,
          availableCalendarFormats: const {CalendarFormat.week: 'Week'},
          calendarStyle: CalendarStyle(
            defaultTextStyle: Fonts().s13w500(ratio),
          ),
          headerStyle: HeaderStyle(
              titleTextStyle: Fonts().s18w700(ratio), titleCentered: true),
          selectedDayPredicate: (day) {
            return isSameDay(selectedDate, day);
          },
          onDaySelected: (selectedDay, focusedDay) {
            widget.onDateSelected!(selectedDay);
            setState(() {
              selectedDate = selectedDay;
              focusedDate = focusedDay; // update `focusedDate` here as well
            });
          },
          onPageChanged: (focusedDay) {
            focusedDate = focusedDay;
          },
        );
      },
    );
  }
}
