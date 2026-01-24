import 'package:ufe/config/io_bloc.dart';

class StudentRulesBloc extends IOBloc {
  final items = [
    StudentRuleModel(
      title: 'БАКАЛАВРЫН ХӨТӨЛБӨРИЙН СУРГАЛТ ЗОХИОН БАЙГУУЛАХ ЖУРАМ',
      fileName: '',
      child: [
        StudentRuleChildModel(
          title:
              'СЭЗИС-ийн РЕКТОРЫН НЭРЭМЖИТ ТЭТГЭЛЭГТ ОЮУТАН ШАЛГАРУУЛАХ УДИРДАМЖ - 2020-02-11',
          pdfUrl:
              'https://virtualclass.ufe.edu.mn/Modules/Rules/zurag/Ректорын%20тэтгэлгийн%20удирдамж.pdf',
        ),
        StudentRuleChildModel(
          title: 'СЭЗИС-ийн БАКАЛАВРЫН ХӨТӨЛБӨРИЙН ЯВЦЫН ШАЛГАЛТЫН УДИРДАМЖ',
          pdfUrl:
              'https://virtualclass.ufe.edu.mn/Modules/Rules/file/yavtsiin_shalgalt_udirdamj.pdf',
        ),
        StudentRuleChildModel(
          title:
              'СЭЗИС-ийн БАКАЛАВРЫН НЭГДСЭН ШАЛГАЛТЫН 1 УДИРДАМЖ (2017 ОНЫ НАМРААС ХОЙШИХ)',
          pdfUrl:
              'https://virtualclass.ufe.edu.mn/Modules/Rules/file/negdsen_shalgalt_2017namraas_juram.pdf',
        ),
        StudentRuleChildModel(
          title: 'СЭЗИС-ийн БАКАЛАВРЫН ХӨТӨЛБӨРИЙН НИЙГМИЙН ДАДЛАГЫН УДИРДАМЖ',
          pdfUrl:
              'https://virtualclass.ufe.edu.mn/Modules/Rules/file/ND_udirdamj_2023.pdf',
        ),
        StudentRuleChildModel(
          title: 'БОДЛОГЫН БАРИМТ БИЧИГ БАТЛАХ ТУХАЙ',
          pdfUrl:
              'https://virtualclass.ufe.edu.mn/Modules/Rules/file/А%20151%202022-08-25%20Бодлогын%20баримт%20бичиг%20батлах%20тухай.pdf?fbclid=IwAR0MFWuvsU2TRAX87NzalmDJE2hr3-PeUSCMKPdZr-uy1-pxtZxdEDKvP0Q',
        ),
        StudentRuleChildModel(
          title: 'БАКАЛАВРЫН СУРГАЛТ ЗОХИОН БАЙГУУЛАХ ЖУРАМ БАТЛАХ ТУХАЙ',
          pdfUrl:
              'https://virtualclass.ufe.edu.mn/downloads/А%20150%202022-08-19%20СЭЗИС-ийн%20Бакалаврын%20сургалт%20зохион%20байгуулах%20журам.pdf?fbclid=IwAR3jCXDlS8zXUemOdSRAVSwG9hpprChtdDy-TVtgn6FdtyCeJrrpocSGnCM',
        ),
      ],
    ),
    StudentRuleModel(
      title: 'БИЗНЕСИЙН УДИРДЛАГЫН МАГИСТРЫН ХӨТӨЛБӨРИЙН СУРГАЛТЫН ЖУРАМ',
      fileName: 'assets/html/student_rule_2.html',
    ),
    StudentRuleModel(
      title: 'МАГИСТРЫН ЗЭРЭГ ХАМГААЛУУЛАХ ЗӨВЛӨЛИЙН ДҮРЭМ',
      fileName: 'assets/html/student_rule_3.html',
    ),
    StudentRuleModel(
      title:
          'БИЗНЕСИЙН УДИРДЛАГЫН МАГИСТРЫН ХӨТӨЛБӨРИЙН ХИЧЭЭЛ ДАХИН СОНГОЖ ҮЗЭХ, ДАВТАН СУРАЛЦАХ',
      fileName: 'assets/html/student_rule_4.html',
    ),
    StudentRuleModel(
      title: 'МВА ХӨТӨЛБӨРИЙН ЕРӨНХИЙ СТАНДАРТ',
      fileName: 'assets/html/student_rule_5.html',
    ),
    StudentRuleModel(
      title: 'СЭЗИС-ийн СОЁЛЫН СТАНДАРТ, ЁС ЗҮЙН ДҮРЭМ',
      fileName: '',
      child: [
        StudentRuleChildModel(
          title: 'СЭЗИС-ийн соёлын стандарт, ёс зүйн дүрэм',
          pdfUrl:
              'https://virtualclass.ufe.edu.mn/downloads/ufe-yoszuindurem2020.pdf',
        ),
      ],
    ),
  ];
}

class StudentRuleModel {
  final String title;
  final String fileName;

  bool isExpanded = false;
  final List<StudentRuleChildModel>? child;

  bool get isExpandable => child != null;

  StudentRuleModel({
    required this.title,
    required this.fileName,
    this.child,
  });
}

class StudentRuleChildModel {
  final String title;
  final String pdfUrl;

  StudentRuleChildModel({
    required this.title,
    required this.pdfUrl,
  });
}
