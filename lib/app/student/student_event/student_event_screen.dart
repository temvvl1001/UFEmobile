import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:ufe/app/student/student_event/student_event_bloc.dart';
import 'package:ufe/app/student/student_event/widgets/student_event_add.dart';
import 'package:ufe/app/student/student_event/widgets/student_event_header.dart';
import 'package:ufe/app/student/student_event/widgets/student_event_list.dart';

import '../../../components/io_list_separated.dart';
import '../../../components/io_no_data.dart';
import '../../../theme/io_color.dart';
import '../../../theme/io_text_style.dart';

class StudentEventScreen extends StatefulWidget {
  final StudentEventBloc bloc;
  StudentEventScreen({required this.bloc});
  @override
  _StudentEventScreenState createState() => _StudentEventScreenState();
}

class _StudentEventScreenState extends State<StudentEventScreen> {
  @override
  void initState() {
    super.initState();
    widget.bloc.retrieveCalendars();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StreamBuilder<Object>(
          initialData: false,
          stream: widget.bloc.reloadCalendarSubj.stream,
          builder: (context, snapshot) {
            return TableCalendar(
              firstDay: DateTime.utc(2010, 10, 16),
              lastDay: DateTime.utc(2030, 3, 14),
              startingDayOfWeek: StartingDayOfWeek.monday,
              focusedDay: widget.bloc.focusedDay,
              selectedDayPredicate: (day) =>
                  isSameDay(widget.bloc.selectedDay, day),
              onDaySelected: widget.bloc.onDaySelected,
              calendarFormat: CalendarFormat.month,
              rangeSelectionMode: RangeSelectionMode.disabled,
              eventLoader: widget.bloc.getEventsForDay,
              onPageChanged: (focusedDay) {
                widget.bloc.focusedDay = focusedDay;
                widget.bloc.retrieveCalendars();
              },
              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleTextFormatter: widget.bloc.getTitleFormat,
              ),
              daysOfWeekStyle: DaysOfWeekStyle(
                weekdayStyle: IOTextStyle.subtitle1,
                weekendStyle:
                    IOTextStyle.subtitle1.copyWith(color: IOColor.blue),
                dowTextFormatter: widget.bloc.getWeekFormat,
              ),
              calendarStyle: CalendarStyle(
                markerMargin: EdgeInsets.symmetric(vertical: 5),
                markerSizeScale: 0.1,
                markerDecoration: BoxDecoration(
                  color: IOColor.orange,
                  shape: BoxShape.circle,
                ),
                defaultTextStyle: IOTextStyle.paragraph1,
                weekendTextStyle:
                    IOTextStyle.paragraph1.copyWith(color: IOColor.blue),
                outsideDaysVisible: false,
              ),
            );
          },
        ),
        StudentEventHeader(
          onTap: () {
            final add = StudentEventAdd(addedEvent: widget.bloc.addEvent);

            showModalBottomSheet(
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              context: context,
              builder: (context) => add,
            );
          },
        ),
        Expanded(
          child: StreamBuilder<Object>(
              initialData: false,
              stream: widget.bloc.reloadEventListSubj.stream,
              builder: (context, snapshot) {
                final _events = widget.bloc.eventsOnDay;
                return _events.isNotEmpty
                    ? IOlistViewSeparated(
                        item: (index) {
                          return StudentEventList(
                            event: _events[index],
                            onTapDelete: widget.bloc.deleteEvent,
                          );
                        },
                        itemCount: widget.bloc.eventsOnDay.length,
                      )
                    : IONoData();
              }),
        )
      ],
    );
  }
}
