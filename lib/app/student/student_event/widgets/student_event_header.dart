import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';

import '../../../../theme/io_color.dart';
import '../../../../theme/io_text_style.dart';

class StudentEventHeader extends StatelessWidget {
  final VoidCallback onTap;

  StudentEventHeader({
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Энэ өдрийн төлөвлөгөө',
            style: IOTextStyle.title1,
          ),
          IconButton(
            padding: EdgeInsets.zero,
            splashRadius: 30,
            icon: Icon(
              Ionicons.add_circle,
              color: IOColor.iconActive,
              size: 30,
            ),
            onPressed: onTap,
          ),
        ],
      ),
    );
  }
}
