import 'package:device_calendar/device_calendar.dart';
import 'package:flutter/services.dart';
import 'package:rxdart/subjects.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../../config/io_bloc.dart';
import '../../../utils/extendtions/date.dart';

class StudentEventBloc extends IOBloc {
  final reloadCalendarSubj = PublishSubject<bool>();
  final reloadEventListSubj = PublishSubject<bool>();

  final _deviceCalendarPlugin = DeviceCalendarPlugin();
  late Calendar _ufeCelandar;
  Map<String, List<Event>> _calendarEvents = {};
  List<Event> eventsOnDay = [];
  DateTime focusedDay = DateTime.now();
  DateTime selectedDay = DateTime.now();

  @override
  dispose() {
    reloadCalendarSubj.close();
    reloadEventListSubj.close();
    super.dispose();
  }

  void retrieveCalendars() async {
    try {
      var permissionsGranted = await _deviceCalendarPlugin.hasPermissions();
      if (permissionsGranted.isSuccess &&
          (permissionsGranted.data == null ||
              permissionsGranted.data == false)) {
        permissionsGranted = await _deviceCalendarPlugin.requestPermissions();
        if (!permissionsGranted.isSuccess ||
            permissionsGranted.data == null ||
            permissionsGranted.data == false) {
          return;
        }
      }

      final calendarsResult = await _deviceCalendarPlugin.retrieveCalendars();
      final _calendars = calendarsResult.data as List<Calendar>;
      final _writible = _calendars.where((c) => c.isReadOnly == false).toList();

      if (_writible.isNotEmpty) {
        _ufeCelandar = _writible.first;
        await _retrieveCalendarEvents();
        reloadList();
      }
    } on PlatformException catch (e) {
      showErrorSubjc.add(e.message ?? '');
    }
  }

  Future _retrieveCalendarEvents() async {
    final startDate = Date.fistDateOfMonth(focusedDay);
    final endDate = Date.lastDateOfMonth(focusedDay);
    var calendarEventsResult = await _deviceCalendarPlugin.retrieveEvents(
      _ufeCelandar.id,
      RetrieveEventsParams(startDate: startDate, endDate: endDate),
    );
    final _list = calendarEventsResult.data as List<Event>;

    _calendarEvents = {};
    for (final _item in _list) {
      if (_item.start != null) {
        final _dateText = Date.getDate('yyyyMMdd', _item.start!);
        _calendarEvents[_dateText] == null
            ? _calendarEvents[_dateText] = [_item]
            : _calendarEvents[_dateText]!.add(_item);
      }
    }
    reloadCalendarSubj.add(true);
  }
  // Future retreiveEvent() async {
  //   final events = await StudentEventDao().getAllSortedByName();
  // }

  void onDaySelected(DateTime selected, DateTime focused) {
    if (!isSameDay(selectedDay, selected)) {
      selectedDay = selected;
      focusedDay = focused;
      reloadAll();
    }
  }

  reloadAll() {
    reloadList();
    reloadCalendarSubj.add(true);
  }

  reloadList() {
    eventsOnDay = getEventsForDay(selectedDay);
    reloadEventListSubj.add(true);
  }

  List<Event> getEventsForDay(DateTime day) {
    final _dateText = Date.getDate('yyyyMMdd', day);
    final _events = _calendarEvents[_dateText] ?? [];
    return _events;
  }

  addEvent(String title, DateTime date) async {
    final _startReminder = date;
    final _endReminder = _startReminder.add(Duration(hours: 12));
    String timeZoneName = 'Asia/Ulaanbaatar';
    tz.Location timeZone = tz.getLocation(timeZoneName);
    tz.TZDateTime startTime = tz.TZDateTime.from(_startReminder, timeZone);
    tz.TZDateTime endTime = tz.TZDateTime.from(_endReminder, timeZone);

    final _event = Event(
      _ufeCelandar.id,
      start: startTime,
      end: endTime,
      title: title,
      description: '',
      recurrenceRule: RecurrenceRule(
        RecurrenceFrequency.Monthly,
        endDate: _endReminder,
      ),
    );
    var createEventResult =
        await _deviceCalendarPlugin.createOrUpdateEvent(_event);

    if (createEventResult?.isSuccess == true) {
      showSuccessSubjc.add('Ажилттай нэмэгдлээ');
      await _retrieveCalendarEvents();
      reloadList();
    } else {
      final _error =
          createEventResult?.errors.map((err) => err.errorMessage).join(' | ');
      showErrorSubjc.add(_error ?? 'Эвэнт нэмэхэд алдаа гарлаа');
    }
  }

  deleteEvent(Event event) async {
    final _deleteResult = await _deviceCalendarPlugin.deleteEventInstance(
      _ufeCelandar.id,
      event.eventId,
      event.start?.millisecondsSinceEpoch,
      event.end?.millisecondsSinceEpoch,
      false,
    );
    if (_deleteResult.isSuccess) {
      showSuccessSubjc.add('Төлөвлөгөө устлаа');
      await _retrieveCalendarEvents();
      reloadList();
    } else {
      final _error =
          _deleteResult.errors.map((err) => err.errorMessage).join(' | ');
      showErrorSubjc.add(_error);
    }
  }

  String getWeekFormat(DateTime date, dynamic local) {
    switch (date.weekday) {
      case DateTime.monday:
        return 'Да';
      case DateTime.tuesday:
        return 'Мя';
      case DateTime.wednesday:
        return 'Лх';
      case DateTime.thursday:
        return 'Пү';
      case DateTime.friday:
        return 'Ба';
      case DateTime.saturday:
        return 'Бя';
      case DateTime.sunday:
        return 'Ня';
      default:
        return '';
    }
  }

  String getTitleFormat(DateTime date, dynamic local) {
    return '${date.year} оны ${date.month}-р сар';
  }
}
