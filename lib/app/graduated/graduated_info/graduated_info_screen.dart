import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:ufe/app/graduated/graduated_info/graduated_info_bloc.dart';
import 'package:ufe/components/io_alert.dart';
import 'package:ufe/components/io_bottom_sheet.dart';
import 'package:ufe/components/io_button.dart';
import 'package:ufe/components/io_button_picker.dart';
import 'package:ufe/components/io_textfield.dart';
import 'package:ufe/components/io_textfield_register.dart';
import 'package:ufe/config/io_screen.dart';
import 'package:ufe/models/user_model.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class GraduatedInfoScreen extends IOScreen {
  static const routeName = 'GraduatedInfoScreen';
  final GraduatedInfoBloc bloc;

  GraduatedInfoScreen({required this.bloc}) : super(bloc: bloc);

  @override
  _State createState() => _State();
}

class _State extends IOScreenState<GraduatedInfoScreen> {
  late StreamSubscription successListener;

  UserModel get _user {
    return widget.bloc.user;
  }

  @override
  void initState() {
    super.initState();
    successListener = widget.bloc.successSubj.listen((value) {
      IOAlert(type: IOAlertType.success, text: value).show(context);
    });
  }

  @override
  void dispose() {
    successListener.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print(_user.toJson());
    return Scaffold(
      backgroundColor: IOColor.background,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
          backgroundColor: IOColor.white,
          automaticallyImplyLeading: false,
          shadowColor: IOColor.borderAlpha,
          centerTitle: true,
          iconTheme: IconThemeData(
            color: IOColor.brand1,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
          ),
          title: Text(
            'Бүртгэл',
            style: IOTextStyle.headline5,
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, widget.bloc.shouldUpdateUser);
              },
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.all(16),
                shape: CircleBorder(),
                elevation: 0,
                shadowColor: Colors.transparent,
                backgroundColor: Colors.white,
              ),
              child: Icon(
                Icons.close,
                color: IOColor.iconActive,
                size: 24,
              ),
            ),
          ]),
      body: StreamBuilder<bool>(
          initialData: false,
          stream: widget.bloc.loadingSubjc.stream,
          builder: (context, loadingSnap) {
            return AbsorbPointer(
              absorbing: loadingSnap.requireData,
              child: SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: AnimationConfiguration.toStaggeredList(
                      duration: Duration(milliseconds: 375),
                      childAnimationBuilder: (widget) => SlideAnimation(
                        horizontalOffset: 50.0,
                        child: FadeInAnimation(
                          child: widget,
                        ),
                      ),
                      children: [
                        IOTextField(
                          placeholder: 'Овог',
                          text: _user.lastName,
                          type: IOTextFieldType.text,
                          isValid: true,
                          onChanged: widget.bloc.setLastname,
                        ),
                        SizedBox(height: 10),
                        IOTextField(
                          placeholder: 'Нэр',
                          text: _user.firstName,
                          type: IOTextFieldType.text,
                          isValid: true,
                          onChanged: widget.bloc.setFirstname,
                        ),
                        SizedBox(height: 10),
                        IOButtonPicker(
                          title: 'Хүйс',
                          value: widget.bloc.getGender,
                          onPressed: () {
                            IOBottomSheet(
                              values: widget.bloc.genderList,
                              onTapped: (index) {
                                setState(() {
                                  widget.bloc
                                      .setGender(widget.bloc.genderList[index]);
                                });
                              },
                            ).show(context);
                          },
                        ),
                        SizedBox(height: 10),
                        IOButtonPicker(
                          title: 'Төрсөн өдөр',
                          value: widget.bloc.getBirthday,
                          onPressed: () async {
                            final DateTime? picked = await showDatePicker(
                              context: context,
                              initialDate: widget.bloc.getBirthdayTime,
                              firstDate: DateTime(1900, 01, 01),
                              lastDate: DateTime.now(),
                            );
                            if (picked != null)
                              setState(() {
                                widget.bloc.setBirthday(picked);
                              });
                          },
                        ),
                        SizedBox(height: 10),
                        IOTextfieldRegister(
                          value: widget.bloc.getRegister,
                          onChanged: (text) {
                            widget.bloc.setRegister(text);
                          },
                        ),
                        SizedBox(height: 10),
                        IOTextField(
                          placeholder: 'Утас',
                          text: _user.phonenumber,
                          type: IOTextFieldType.text,
                          isValid: true,
                          onChanged: widget.bloc.setPhone,
                        ),
                        SizedBox(height: 10),
                        IOTextField(
                          placeholder: 'И-Мэйл',
                          text: _user.email,
                          type: IOTextFieldType.text,
                          isValid: true,
                          onChanged: widget.bloc.setEmail,
                        ),
                        SizedBox(height: 10),
                        IOButtonPicker(
                          title: 'Төгссөн он',
                          value: widget.bloc.getEndDate,
                          onPressed: () async {
                            final DateTime? picked = await showDatePicker(
                              context: context,
                              initialDate: widget.bloc.getEndDateTime,
                              firstDate: DateTime(1900, 01, 01),
                              lastDate: DateTime.now(),
                            );
                            if (picked != null)
                              setState(() {
                                widget.bloc.setEndDate(picked);
                              });
                          },
                        ),
                        SizedBox(height: 10),
                        IOTextField(
                          placeholder: 'Ажиллаж буй байгууллага',
                          text: _user.organizationName,
                          type: IOTextFieldType.text,
                          isValid: true,
                          onChanged: widget.bloc.setOrg,
                        ),
                        SizedBox(height: 10),
                        IOButtonPicker(
                          title: 'Мэргэжил',
                          value: _user.occupation,
                          onPressed: () {
                            IOBottomSheet(
                              values: widget.bloc.occupation,
                              onTapped: (index) {
                                setState(() {
                                  widget.bloc.setOccupation(
                                    widget.bloc.occupation[index],
                                  );
                                });
                              },
                            ).show(context);
                          },
                        ),
                        SizedBox(height: 20),
                        StreamBuilder<bool>(
                          initialData: false,
                          stream: widget.bloc.validSubj.stream,
                          builder: (context, validSnap) {
                            return IOButton(
                              title: 'ШИНЭЧЛЭХ',
                              isLoading: loadingSnap.requireData,
                              type: IOButtonType.blue,
                              isEnabled: validSnap.requireData,
                              onPressed: widget.bloc.sendInfo,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
    );
  }
}
