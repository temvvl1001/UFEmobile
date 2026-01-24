import 'package:ufe/config/io_bloc.dart';

class StudentUnionBloc extends IOBloc {
  final listData = [
    StudentUnionModel(
        name: "Акира клубын танилцуулга",
        shortName: "Акира клуб",
        url: "https://ufe.edu.mn/c/18/i/331"),
    StudentUnionModel(
        name: "Агшин клубын танилцуулга",
        shortName: "Агшин клуб",
        url: "https://ufe.edu.mn/c/18/i/332"),
    StudentUnionModel(
        name: "Айсек клубын танилцуулга",
        shortName: "Айсек клуб",
        url: "https://ufe.edu.mn/c/18/i/335"),
    StudentUnionModel(
        name: "Акси клубын танилцуулга",
        shortName: "Акси клуб",
        url: "https://ufe.edu.mn/c/18/i/337"),
    StudentUnionModel(
        name: "Бета клубын танилцуулга",
        shortName: "Бета клуб",
        url: "https://ufe.edu.mn/c/18/i/338"),
    StudentUnionModel(
        name: "Капс клубын танилцуулга",
        shortName: "Капс клуб",
        url: "https://ufe.edu.mn/c/18/i/339"),
    StudentUnionModel(
        name: "Кобалт клубын танилцуулга",
        shortName: "Кобалт клуб",
        url: "https://ufe.edu.mn/c/18/i/340"),
    StudentUnionModel(
        name: "Максимум клубын танилцуулга",
        shortName: "Максимум клуб",
        url: "https://ufe.edu.mn/c/18/i/341"),
    StudentUnionModel(
        name: "Оргил клубын танилцуулга",
        shortName: "Оргил клуб",
        url: "https://ufe.edu.mn/c/18/i/342"),
    StudentUnionModel(
        name: "Оюуны хээ клубын танилцуулга",
        shortName: "Оюуны хээ клуб",
        url: "https://ufe.edu.mn/c/18/i/343"),
    StudentUnionModel(
        name: "Радокс клубын танилцуулга",
        shortName: "Радокс клуб",
        url: "https://ufe.edu.mn/c/18/i/344"),
    StudentUnionModel(
        name: "Ротаракт клубын танилцуулга",
        shortName: "Ротаракт клуб",
        url: "https://ufe.edu.mn/c/18/i/345"),
    StudentUnionModel(
        name: "Старт-ап клубын танилцуулга",
        shortName: "Старт-ап клуб",
        url: "https://ufe.edu.mn/c/18/i/346"),
    StudentUnionModel(
        name: "Сэтгэшгүй клубын танилцуулга",
        shortName: "Сэтгэшгүй клуб",
        url: "https://ufe.edu.mn/c/18/i/347"),
    StudentUnionModel(
        name: "Такологи клубын танилцуулга",
        shortName: "Такологи клуб",
        url: "https://ufe.edu.mn/c/18/i/348"),
    StudentUnionModel(
        name: "Улаан загалмай клубын танилцуулга",
        shortName: "Улаан загалмай клуб",
        url: "https://ufe.edu.mn/c/18/i/349"),
    StudentUnionModel(
        name: "Фанат клубын танилцуулга",
        shortName: "Фанат клуб",
        url: "https://ufe.edu.mn/c/18/i/350"),
    StudentUnionModel(
        name: "Hive клубын танилцуулга",
        shortName: "Hive клуб",
        url: "https://ufe.edu.mn/c/18/i/351"),
    StudentUnionModel(
        name: "Хөрөнгө оруулалтын сан клубын танилцуулга",
        shortName: "Хөрөнгө оруулалтын сан клуб",
        url: "https://ufe.edu.mn/c/18/i/352"),
    StudentUnionModel(
        name: "Хэмнэл клубын танилцуулга",
        shortName: "Хэмнэл клуб",
        url: "https://ufe.edu.mn/c/18/i/353"),
    StudentUnionModel(
        name: "Цэцэн бэрс клубын танилцуулга",
        shortName: "Цэцэн бэрс клуб",
        url: "https://ufe.edu.mn/c/18/i/354"),
    StudentUnionModel(
        name: "Эдийн засагчдын клубын танилцуулга",
        shortName: "Эдийн засагчдын клуб",
        url: "https://ufe.edu.mn/c/18/i/356"),
    StudentUnionModel(
        name: "Этика клубын танилцуулга",
        shortName: "Этика клуб",
        url: "https://ufe.edu.mn/c/18/i/357"),
    StudentUnionModel(
        name: "CSC клубын танилцуулга",
        shortName: "CSC клуб",
        url: "https://ufe.edu.mn/c/18/i/358"),
    StudentUnionModel(
        name: "PIA клубын танилцуулга",
        shortName: "PIA клуб",
        url: "https://ufe.edu.mn/c/18/i/359"),
    StudentUnionModel(
        name: "Чөлөөт бичээчид клубын танилцуулга",
        shortName: "Чөлөөт бичээчид клуб",
        url: "https://ufe.edu.mn/c/18/i/360"),
  ];
}

class StudentUnionModel {
  final String name;
  final String shortName;
  final String url;

  StudentUnionModel({
    required this.name,
    required this.shortName,
    required this.url,
  });
}
