import 'package:device_calendar/device_calendar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:ufe/app/student/student_event/widgets/student_event_delete.dart';

import '../../../../theme/io_color.dart';
import '../../../../theme/io_text_style.dart';
import '../../../../utils/extendtions/date.dart';

class StudentEventList extends StatelessWidget {
  final Event event;
  final ValueChanged<Event> onTapDelete;
  StudentEventList({
    required this.event,
    required this.onTapDelete,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: IOColor.backgroundSecondary,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            Date.getDate('HH:mm', event.start ?? DateTime.now()),
            style: IOTextStyle.title2,
          ),
          Expanded(
            child: Text(
              ' - ' + (event.title ?? ''),
              style: IOTextStyle.paragraph1,
            ),
          ),
          SizedBox(
            width: 20,
            height: 20,
            child: IconButton(
              padding: EdgeInsets.zero,
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              icon: Icon(
                MaterialIcons.more_vert,
                color: IOColor.iconActive,
                size: 20,
              ),
              onPressed: () {
                StudentEventDelete(
                  onTapDelete: () {
                    onTapDelete(event);
                  },
                ).show(context);
              },
            ),
          )
        ],
      ),
    );
  }
}
