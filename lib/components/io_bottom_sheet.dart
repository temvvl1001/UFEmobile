import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';

class IOBottomSheet extends StatelessWidget {
  final List<String> values;
  final ValueChanged<int> onTapped;

  IOBottomSheet({
    required this.values,
    required this.onTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: IOColor.white,
      child: ListView.separated(
        itemBuilder: (context, index) {
          return Stack(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: IOColor.background,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(values[index]),
                    ),
                  )
                ],
              ),
              Positioned.fill(
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                      highlightColor: Colors.transparent,
                      borderRadius: BorderRadius.circular(15),
                      onTap: () {
                        Navigator.pop(context);
                        onTapped(index);
                      }),
                ),
              )
            ],
          );
        },
        separatorBuilder: (context, index) {
          return SizedBox(height: 10);
        },
        padding: EdgeInsets.all(20),
        itemCount: values.length,
      ),
    );
  }

  show(BuildContext context) {
    showModalBottomSheet(
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) => this,
    );
  }
}
