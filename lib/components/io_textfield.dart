import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_font.dart';
import 'package:ufe/theme/io_text_style.dart';

class IOTextField extends StatefulWidget {
  final String placeholder;
  final String? text;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final IOTextFieldType type;
  final bool isValid;
  final bool autoFocus;
  final Function(String) onChanged;

  IOTextField({
    required this.placeholder,
    required this.type,
    required this.isValid,
    required this.onChanged,
    this.text,
    this.autoFocus = false,
    this.prefixIcon,
    this.suffixIcon,
  });

  @override
  _IOTextFieldState createState() => _IOTextFieldState();
}

class _IOTextFieldState extends State<IOTextField> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  bool _secureText = false;

  // bool get _focused {
  //   return _focusNode.hasFocus;
  // }

  TextInputType get _keyboardType {
    switch (widget.type) {
      case IOTextFieldType.text:
        return TextInputType.text;
      case IOTextFieldType.number:
        return TextInputType.number;
      case IOTextFieldType.amount:
        return TextInputType.number;
      case IOTextFieldType.email:
        return TextInputType.emailAddress;
      case IOTextFieldType.phone:
        return TextInputType.phone;
      case IOTextFieldType.password:
        return TextInputType.text;
      default:
        return TextInputType.text;
    }
  }

  Widget? get _prefixIcon {
    if (widget.prefixIcon != null) {
      return Container(
        width: 35.0,
        padding: EdgeInsets.fromLTRB(0, 15, 15, 15),
        child: Icon(
          widget.prefixIcon,
          color: IOColor.textHigh,
        ),
      );
    } else {
      return null;
    }
  }

  Widget? get _suffixIcon {
    if (widget.suffixIcon != null) {
      return Container(
        width: 20.0,
        child: Icon(widget.suffixIcon),
        color: IOColor.textHigh,
      );
    } else {
      return null;
    }
  }

  @override
  void initState() {
    super.initState();

    _secureText = widget.type == IOTextFieldType.password;
    _controller.text = widget.text ?? '';
    _focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void didUpdateWidget(covariant IOTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text) _controller.text = widget.text ?? '';
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      padding: EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: IOColor.backgroundSecondary,
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        maxLength: 100,
        obscureText: _secureText,
        keyboardType: _keyboardType,
        cursorColor: Colors.black,
        controller: _controller,
        focusNode: _focusNode,
        style: IOTextStyle.headline5.copyWith(fontFamily: IOFont.regular),
        enableSuggestions: false,
        autocorrect: false,
        autofocus: widget.autoFocus,
        // inputFormatters: [
        //   if (widget.type == MTextFieldType.amount) _currencyFormatter,
        // ],
        decoration: InputDecoration(
          counterText: '',
          labelText: widget.placeholder,
          labelStyle: IOTextStyle.headline5.copyWith(
            fontFamily: IOFont.regular,
            color: IOColor.textMedium,
          ),
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          // focusedBorder: OutlineInputBorder(
          //   borderRadius: BorderRadius.circular(15),
          //   borderSide: BorderSide(color: IOColor.borderAlpha, width: 4),
          // ),
          // enabledBorder: OutlineInputBorder(
          //   borderRadius: BorderRadius.circular(15),
          //   borderSide:
          //       BorderSide(color: IOColor.backgroundSecondary, width: 4),
          // ),
          suffixIcon: _suffixIcon,
          suffixIconConstraints: BoxConstraints(
            minWidth: 35,
            minHeight: 54,
          ),
          prefixIcon: _prefixIcon,
          prefixIconConstraints: BoxConstraints(
            minWidth: 35,
            minHeight: 54,
          ),
        ),
        onChanged: (text) {
          // if (widget.type == MTextFieldType.amount)
          //   widget.onChanged(_currencyFormatter.value(text));
          // else
          widget.onChanged(text);
        },
      ),
    );
  }
}

enum IOTextFieldType {
  text,
  number,
  amount,
  email,
  phone,
  password,
}
