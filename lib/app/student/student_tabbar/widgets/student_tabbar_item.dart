import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';

class StudentTabbarItem extends StatelessWidget {
  final IconData icon;
  final int index;
  final int currentIndex;
  final Function(int) onPressed;

  StudentTabbarItem({
    required this.icon,
    required this.index,
    required this.currentIndex,
    required this.onPressed,
  });

  bool get _isActive {
    return index == currentIndex;
  }

  Color get _iconColor {
    return _isActive ? IOColor.iconActive : IOColor.iconInactive;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: IconButton(
        icon: Icon(
          icon,
          color: _iconColor,
        ),
        onPressed: () {
          onPressed(index);
        },
      ),
    );
  }
}
