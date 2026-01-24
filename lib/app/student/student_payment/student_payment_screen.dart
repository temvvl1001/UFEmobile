import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_payment/student_payment_bloc.dart';
import 'package:ufe/app/student/student_payment/student_payment_model.dart';
import 'package:ufe/components/io_circular_indicator.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/components/io_service_fail.dart';
import 'package:ufe/config/io_screen.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentPaymentScreen extends IOScreen {
  static const routeName = 'StudentPaymentScreen';
  final StudentPaymentBloc bloc;

  StudentPaymentScreen({required this.bloc}) : super(bloc: bloc);

  @override
  _StudentPaymentScreenState createState() => _StudentPaymentScreenState();
}

class _StudentPaymentScreenState extends IOScreenState<StudentPaymentScreen> {
  @override
  void initState() {
    super.initState();
    widget.bloc.getPayment();
  }

  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: 'Төлбөр',
      child: StreamBuilder<bool>(
          stream: widget.bloc.loadingSubjc.stream,
          builder: (context, snapshot) {
            return snapshot.hasData
                ? _buildList()
                : snapshot.hasError
                    ? IOServiceFail(text: snapshot.error as String)
                    : IOCircularIndicator();
          }),
    );
  }

  _buildList() {
    final _payments = widget.bloc.payments;
    return ListView.separated(
      itemBuilder: (context, index) {
        return _ListWidget(
          model: _payments[index],
        );
      },
      separatorBuilder: (context, index) {
        return SizedBox(height: 10);
      },
      padding: EdgeInsets.all(20),
      itemCount: _payments.length,
    );
  }
}

class _ListWidget extends StatelessWidget {
  final StudentPaymentModel model;

  _ListWidget({required this.model});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: IOColor.backgroundSecondary,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Text(
            model.invDesctiption,
            style: IOTextStyle.subtitle1,
          ),
          SizedBox(height: 5),
          _ItemWidget(
            desc: 'он сар өдөр',
            value: model.invDate,
          ),
          _ItemWidget(
            desc: 'төлбөрийн авлага',
            value: model.dtAmt.toString() + ' ' + model.currencyID,
          ),
          _ItemWidget(
            desc: 'төлсөн дүн',
            value: model.ktAmt.toString() + ' ' + model.currencyID,
          ),
          _ItemWidget(
            desc: 'нийт үлдэгдэл',
            value: model.total.toString() + ' ' + model.currencyID,
          ),
        ],
      ),
    );
  }
}

class _ItemWidget extends StatelessWidget {
  final String desc;
  final String value;

  _ItemWidget({required this.desc, required this.value});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            desc,
            style: IOTextStyle.paragraph1.copyWith(color: IOColor.textMedium),
          ),
          Text(
            value,
            style: IOTextStyle.paragraph1,
          ),
        ],
      ),
    );
  }
}
