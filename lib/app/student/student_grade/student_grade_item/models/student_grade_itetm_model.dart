import 'package:g_json/g_json.dart';
import 'package:ufe/utils/extendtions/date.dart';

class StudentGradeItemModel {
  final String curriculumMappingGradingTypeName;
  final String orderNumber;
  final double avakhOnoo;
  final double point;
  final String note;
  final DateTime date;

  StudentGradeItemModel(JSON json)
      : curriculumMappingGradingTypeName =
            json['curriculum_mapping_grading_type_name'].stringValue,
        orderNumber = json['ordernumber'].stringValue,
        avakhOnoo = double.parse(json['avakh_onoo'].stringValue),
        point = double.parse(json['point'].stringValue),
        note = json['note'].stringValue,
        date = Date.toDate(json['date_of_lesson'].stringValue);
}
