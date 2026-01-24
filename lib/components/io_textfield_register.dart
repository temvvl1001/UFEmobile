import 'package:flutter/material.dart';

import 'io_bottom_sheet.dart';
import 'io_button_picker.dart';
import 'io_textfield.dart';

class IOTextfieldRegister extends StatefulWidget {
  final String value;
  final ValueChanged<String> onChanged;

  IOTextfieldRegister({required this.value, required this.onChanged});

  @override
  _IOTextfieldRegisterState createState() => _IOTextfieldRegisterState();
}

class _IOTextfieldRegisterState extends State<IOTextfieldRegister> {
  String letter1 = '';
  String letter2 = '';
  String numberText = '';

  String get _allText {
    return letter1 + letter2 + numberText;
  }

  final registerData = [
    "А",
    "Б",
    "В",
    "Г",
    "Д",
    "Е",
    "Ё",
    "Ж",
    "З",
    "И",
    "Й",
    "К",
    "Л",
    "М",
    "Н",
    "О",
    "Ө",
    "П",
    "Р",
    "С",
    "Т",
    "У",
    "Ү",
    "Ф",
    "Х",
    "Ц",
    "Ч",
    "Ш",
    "Щ",
    "Ъ",
    "Ы",
    "Ь",
    "Э",
    "Ю",
    "Я"
  ];

  @override
  void initState() {
    super.initState();
    if (widget.value.isNotEmpty) {
      letter1 = widget.value.substring(0, 1);
      letter2 = widget.value.substring(1, 2);
      numberText = widget.value.substring(2, 8);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            width: 70,
            child: IOButtonPicker(
              title: 'A',
              floating: false,
              value: letter1,
              onPressed: () {
                IOBottomSheet(
                  values: registerData,
                  onTapped: (index) {
                    setState(() {
                      letter1 = registerData[index];
                      widget.onChanged(_allText);
                    });
                  },
                ).show(context);
              },
            ),
          ),
          SizedBox(width: 15),
          Container(
            width: 70,
            child: IOButtonPicker(
              title: 'A',
              floating: false,
              value: letter2,
              onPressed: () {
                IOBottomSheet(
                  values: registerData,
                  onTapped: (index) {
                    setState(() {
                      letter2 = registerData[index];
                      widget.onChanged(_allText);
                    });
                  },
                ).show(context);
              },
            ),
          ),
          SizedBox(width: 15),
          Expanded(
            child: IOTextField(
              placeholder: 'Регистрийн дугаар',
              text: numberText,
              type: IOTextFieldType.number,
              isValid: true,
              onChanged: (text) {
                numberText = text;
                widget.onChanged(_allText);
              },
            ),
          ),
        ],
      ),
    );
  }
}
