import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_book/student_book_screen.dart';
import 'package:ufe/app/webview_screen/webview_model.dart';
import 'package:ufe/app/webview_screen/webview_screen.dart';
import 'package:ufe/components/io_list_separated.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/components/io_text_row.dart';

class StudentLibraryScreen extends StatefulWidget {
  static const routeName = 'StudentLibraryScreen';

  @override
  _StudentLibraryScreenState createState() => _StudentLibraryScreenState();
}

class _StudentLibraryScreenState extends State<StudentLibraryScreen> {
  final items = [
    'Лавлагаа, мэдээллийн хайлтын систем',
    'Номын сан электрон каталог',
    // 'Түрээсийн ном'
  ];

  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: 'Номын сан',
      child: IOlistViewSeparated(
        item: (index) {
          return IOTextRow(
            title: items[index],
            onTap: () {
              _tappedItem(index);
            },
          );
        },
        itemCount: items.length,
      ),
    );
  }

  _tappedItem(int index) {
    switch (index) {
      case 0:
        final _model = WebViewModel(
          title: items[index],
          url: 'http://search.ebscohost.com',
        );
        Navigator.pushNamed(
          context,
          WebViewScreen.routeName,
          arguments: _model,
        );
        break;
      case 1:
        final _model = WebViewModel(
          title: items[index],
          url: 'https://lib4u.online/?lib=ufe',
        );
        Navigator.pushNamed(
          context,
          WebViewScreen.routeName,
          arguments: _model,
        );
        break;
      case 2:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => StudentBookScreen(),
          ),
        );
        break;
    }
  }
}
