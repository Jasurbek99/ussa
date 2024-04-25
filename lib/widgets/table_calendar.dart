import 'package:flutter/material.dart';
import 'package:services_app/utils/resources.dart';
import 'package:table_calendar/table_calendar.dart';

class CustomCalendar extends StatefulWidget {
  CustomCalendar({
    super.key,
    required this.focusedDate,
    required this.selectedDate,
  });
  DateTime focusedDate;
  DateTime? selectedDate;

  @override
  State<CustomCalendar> createState() => _CustomCalendarState();
}

class _CustomCalendarState extends State<CustomCalendar> {
  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return TableCalendar(
      firstDay: DateTime.utc(2020, 1, 1),
      lastDay: DateTime.utc(2030, 12, 31),
      focusedDay: widget.focusedDate,
      calendarFormat: CalendarFormat.week,
      availableCalendarFormats: const {CalendarFormat.week: 'Week'},
      calendarStyle: CalendarStyle(
        defaultTextStyle: Fonts().s13w500(ratio),
      ),
      headerStyle: HeaderStyle(
          // headerPadding: EdgeInsets.only(left: 12 * ratio, top: 15 * ratio),
          titleTextStyle: Fonts().s18w700(ratio),
          titleCentered: true
          // leftChevronVisible: false,
          // rightChevronIcon: const Row(
          //   mainAxisSize: MainAxisSize.min,
          //   children: [
          //     Icon(
          //       Icons.chevron_left,
          //       color: AppColors.activeColor,
          //     ),
          //     Icon(
          //       Icons.chevron_right,
          //       color: AppColors.activeColor,
          //     ),
          //   ],
          // ),
          ),
      selectedDayPredicate: (day) {
        return isSameDay(widget.selectedDate, day);
      },
      onDaySelected: (selectedDay, focusedDay) {
        setState(() {
          widget.selectedDate = selectedDay;
          widget.focusedDate =
              focusedDay; // update `widget.focusedDate` here as well
        });
      },
      onPageChanged: (focusedDay) {
        widget.focusedDate = focusedDay;
      },
    );
  }
}
