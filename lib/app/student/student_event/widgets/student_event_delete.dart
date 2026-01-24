import 'package:flutter/material.dart';

import '../../../../components/io_button.dart';
import '../../../../theme/io_color.dart';

class StudentEventDelete extends StatelessWidget {
  final VoidCallback onTapDelete;

  StudentEventDelete({
    required this.onTapDelete,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40 + 48 + MediaQuery.of(context).padding.bottom,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          IOButton(
              title: 'Устгах',
              type: IOButtonType.blue,
              onPressed: () {
                Navigator.pop(context);
                onTapDelete();
              }),
        ],
      ),
    );
  }

  show(BuildContext context) {
    showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) => this,
    );
  }
}
