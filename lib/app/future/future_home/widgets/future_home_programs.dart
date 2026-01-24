import 'package:flutter/material.dart';
import 'package:ufe/app/future/future_home/models/future_program_model.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class FutureHomePrograms extends StatelessWidget {
  final programs = ExtendedFutureProgramModel.all;
  final ValueChanged<FutureProgramSectionModel> onTap;
  FutureHomePrograms({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Wrap(
        spacing: 15,
        runSpacing: 15,
        children: programs
            .map(
              (e) => _Button(
                color1: e.color1,
                color2: e.color2,
                imageColor: e.imageColor,
                title: e.name,
                image: 'assets/icons/ic_graduate.png',
                onPressed: () => onTap(e),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _Button extends StatelessWidget {
  final Color color1;
  final Color color2;
  final Color imageColor;
  final String title;
  final String image;
  final VoidCallback onPressed;

  _Button({
    required this.color1,
    required this.color2,
    required this.imageColor,
    required this.title,
    required this.image,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      width: (MediaQuery.of(context).size.width - 70) / 3,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(20),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                offset: Offset.zero,
                blurRadius: 15,
                spreadRadius: 0,
                color: Color.fromRGBO(0, 0, 0, 0.15),
              ),
            ],
            gradient: LinearGradient(
              colors: [
                color1,
                color2,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Container(
            padding: EdgeInsets.all(15),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  width: 50,
                  height: 50,
                  child: Image.asset(
                    image,
                    color: imageColor,
                  ),
                ),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: IOTextStyle.caption1.copyWith(color: IOColor.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
