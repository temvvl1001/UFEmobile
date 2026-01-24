import 'package:g_json/g_json.dart';

class StudentPaymentModel {
  final String invDate;
  final String currencyID;
  final String invDesctiption;
  final int dtAmt;
  final int ktAmt;
  final int total;

  StudentPaymentModel(JSON json)
      : invDate = json['invDate'].stringValue,
        currencyID = json['currencyID'].stringValue,
        invDesctiption = json['invDesctiption'].stringValue,
        dtAmt = json['dtAmt'].integerValue,
        ktAmt = json['ktAmt'].integerValue,
        total = json['total'].integerValue;
}
