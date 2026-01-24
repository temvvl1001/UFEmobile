import 'package:flutter/material.dart';

import '../../../../components/io_button.dart';
import '../../../../components/io_button_picker.dart';
import '../../../../components/io_textfield.dart';
import '../../../../theme/io_color.dart';
import '../../../../utils/extendtions/date.dart';

class StudentEventAdd extends StatefulWidget {
  final Function(String, DateTime) addedEvent;

  StudentEventAdd({required this.addedEvent});

  @override
  _StudentEventAddState createState() => _StudentEventAddState();
}

class _StudentEventAddState extends State<StudentEventAdd> {
  String title = '';
  DateTime date = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40 + 60 + 54 + 54 + 48 + MediaQuery.of(context).padding.bottom,
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        20 + MediaQuery.of(context).padding.bottom,
      ),
      decoration: BoxDecoration(
        color: IOColor.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            IOTextField(
              placeholder: 'Төлөвлөгөөний нэр',
              type: IOTextFieldType.text,
              isValid: true,
              onChanged: (text) {
                title = text;
              },
            ),
            SizedBox(height: 20),
            IOButtonPicker(
              title: 'Өдөр',
              value: Date.getDate('yyyy-MM-dd HH:mm', date),
              onPressed: () async {
                final DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2050, 01, 01),
                );
                if (picked != null)
                  setState(() {
                    date = picked;
                  });
              },
            ),
            SizedBox(height: 40),
            IOButton(
              title: 'Нэмэх',
              type: IOButtonType.blue,
              onPressed: () {
                Navigator.pop(context);
                widget.addedEvent(title, date);
              },
            ),
          ],
        ),
      ),
    );
  }
}
