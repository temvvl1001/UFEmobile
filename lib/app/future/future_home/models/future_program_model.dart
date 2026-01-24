import 'package:flutter/material.dart';

class FutureProgramSectionModel {
  final String name;
  final Color color1;
  final Color color2;
  final Color imageColor;
  final List<FutureProgramItemModel> items;

  FutureProgramSectionModel({
    required this.name,
    required this.color1,
    required this.color2,
    required this.imageColor,
    required this.items,
  });
}

class FutureProgramItemModel {
  final String name;
  final String url;

  FutureProgramItemModel({
    required this.name,
    required this.url,
  });
}

extension ExtendedFutureProgramModel on FutureProgramSectionModel {
  static final List<FutureProgramSectionModel> all = [
    FutureProgramSectionModel(
      name: 'Бакалаврын үндсэн хөтөлбөр',
      color1: Color(0xFFFFA07A).withOpacity(0.8),
      color2: Color(0xFFFFA07A),
      imageColor: Color(0xFFFF6347).withOpacity(0.6),
      items: [
        FutureProgramItemModel(
          name: 'Аялал жуулчлал',
          url: 'https://ufe.edu.mn/c/7/i/43?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'Банк',
          url: 'https://ufe.edu.mn/c/7/i/44?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'Бизнесийн удирдлага',
          url: 'https://ufe.edu.mn/c/7/i/53?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'Даатгал',
          url: 'https://ufe.edu.mn/c/7/i/59?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'Зочлох үйлчилгээний менежмент',
          url: 'https://ufe.edu.mn/c/7/i/60?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'Маркетинг',
          url: 'https://ufe.edu.mn/c/7/i/61?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'Мэдээллийн систем',
          url: 'https://ufe.edu.mn/c/7/i/64?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'Нягтлан бодох бүртгэл',
          url: 'https://ufe.edu.mn/c/7/i/66?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'Санхүү',
          url: 'https://ufe.edu.mn/c/7/i/67?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'Санхүүгийн манлайлал',
          url: 'https://ufe.edu.mn/c/7/i/70?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'Худалдаа',
          url: 'https://ufe.edu.mn/c/7/i/72?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'Эдийн засаг',
          url: 'https://ufe.edu.mn/c/7/i/257?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'Энтрепренершип',
          url: 'https://ufe.edu.mn/c/7/i/524?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'Эрх зүй',
          url: 'https://ufe.edu.mn/c/7/i/596?groupName=bachelor-2.0',
        ),
      ],
    ),
    FutureProgramSectionModel(
      name: 'Бакалаврын хамтрасан 2+2 хөтөлбөр',
      color1: Color(0xFFADD8E9).withOpacity(0.8),
      color2: Color(0xFFADD8E9),
      imageColor: Color(0xFF4682B4).withOpacity(0.6),
      items: [
        FutureProgramItemModel(
          name: 'БНСУ - Солбридж олон улсын бизнесийн сургууль',
          url: 'https://ufe.edu.mn/c/7/i/45?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'БНСУ - Хандонг Глобал их сургууль',
          url: 'https://ufe.edu.mn/c/7/i/46?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'ОХУ-ын засгийн газрын дэргэдэх Санхүүгийн Их сургууль',
          url: 'https://ufe.edu.mn/c/7/i/48?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'ОХУ - Эрхүүгийн үндэсний судалгааны техникийн их сургууль',
          url: 'https://ufe.edu.mn/c/7/i/49?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'Тайвань улс - Азийн их сургууль',
          url: 'https://ufe.edu.mn/c/7/i/50?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'БНХАУ - Донгвей Санхүү эдийн засгийн их сургууль',
          url: 'https://ufe.edu.mn/c/7/i/51?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'БНХАУ - Далианы их сургууль',
          url: 'https://ufe.edu.mn/c/7/i/52?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'БНХАУ - Далианы Политехникийн их сургууль',
          url: 'https://ufe.edu.mn/c/7/i/54?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'ОХУ - Дорнод Сибирын технологи удирдлагын их сургууль',
          url: 'https://ufe.edu.mn/c/7/i/55?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'Япон улс - Аялал жуулчлалын хөтөлбөрийн цалинтай дадлага',
          url: 'https://ufe.edu.mn/c/7/i/56?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'БНХАУ - Шандонг аялал жуулчлал, зочлох үйлчилгээний коллеж',
          url: 'https://ufe.edu.mn/c/7/i/57?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'Далхаузи их сургууль',
          url: 'https://ufe.edu.mn/c/7/i/652?groupName=bachelor-2.0',
        ),
        FutureProgramItemModel(
          name: 'BHMS- Бизнес, зочид буудлын менежментийн сургууль',
          url: 'https://ufe.edu.mn/c/7/i/729?groupName=bachelor-2.0',
        ),
      ],
    ),
    FutureProgramSectionModel(
      name: 'Олон улсын мэргэшсэн хөтөлбөр',
      color1: Color(0xFFD8BFD8).withOpacity(0.8),
      color2: Color(0xFFD8BFD8),
      imageColor: Color(0xFF9370DB).withOpacity(0.6),
      items: [
        FutureProgramItemModel(
          name: 'ACCA хөтөлбөр',
          url: 'https://ufe.edu.mn/c/9/i/492?groupName=what-is-ACCA',
        ),
        FutureProgramItemModel(
          name: 'CGMA хөтөлбөр',
          url: 'https://ufe.edu.mn/c/9/i/492?groupName=what-is-ACCA',
        ),
      ],
    ),
  ];
}
