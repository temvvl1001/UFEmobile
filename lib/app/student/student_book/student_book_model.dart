class StudentBookModel {
  final String title;
  final String auther;
  final String price;
  final String image;
  final bool hasBasket;
  final bool hasBuy;

  StudentBookModel({
    required this.title,
    required this.auther,
    required this.price,
    required this.image,
    required this.hasBasket,
    required this.hasBuy,
  });
}

extension StudentBookMock on StudentBookModel {
  static List<StudentBookModel> getBuy() =>
      books.where((e) => e.hasBuy).toList();
  static List<StudentBookModel> getBasket() =>
      books.where((e) => e.hasBasket).toList();
  static List<StudentBookModel> getBook() =>
      books.where((e) => !e.hasBasket && !e.hasBuy).toList();

  static final books = [
    StudentBookModel(
      title: 'НЯГТЛАН БОДОХ БҮРТГЭЛИЙН ҮНДЭС',
      auther: 'Ж.Нямсүрэн Н.Шинэ-Өлзий',
      price: '19000',
      image: 'assets/images/img_book_1.jpg',
      hasBasket: false,
      hasBuy: true,
    ),
    StudentBookModel(
      title: 'САНХҮҮГИЙН СИСТЕМИЙН ҮНДЭС',
      auther: 'Ухаасай овогтой Гүрийн Балж',
      price: '8000',
      image: 'assets/images/img_book_2.jpg',
      hasBasket: false,
      hasBuy: false,
    ),
    StudentBookModel(
      title: 'САНХҮҮ УДИРДЛАГА',
      auther: 'Б.Бүжинлхам',
      price: '9000',
      image: 'assets/images/img_book_3.jpg',
      hasBasket: false,
      hasBuy: false,
    ),
    StudentBookModel(
      title: 'МЭДЭЭЛЛИЙН ТЕХНОЛОГИ',
      auther: 'Ж.Нямсүрэн Н.Шинэ-Өлзий',
      image: 'assets/images/img_book_4.jpg',
      price: '10000',
      hasBasket: false,
      hasBuy: false,
    ),
    StudentBookModel(
      title: 'НЯГТЛАН БОДОХ БҮРТГЭЛИЙН ҮНДЭС',
      auther: 'Ж.Нямсүрэн Н.Шинэ-Өлзий',
      price: '13000',
      image: 'assets/images/img_book_5.jpg',
      hasBasket: false,
      hasBuy: true,
    ),
    StudentBookModel(
      title: 'САНХҮҮГИЙН СИСТЕМИЙН ҮНДЭС',
      auther: 'Ухаасай овогтой Гүрийн Балж',
      price: '15000',
      image: 'assets/images/img_book_6.jpg',
      hasBasket: true,
      hasBuy: false,
    ),
    StudentBookModel(
      title: 'САНХҮҮ УДИРДЛАГА',
      auther: 'Б.Бүжинлхам',
      price: '5000',
      image: 'assets/images/img_book_7.jpg',
      hasBasket: true,
      hasBuy: false,
    ),
    StudentBookModel(
      title: 'МЭДЭЭЛЛИЙН ТЕХНОЛОГИ',
      auther: 'Ж.Нямсүрэн Н.Шинэ-Өлзий',
      image: 'assets/images/img_book_8.jpg',
      price: '10000',
      hasBasket: false,
      hasBuy: false,
    ),
    StudentBookModel(
      title: 'САНХҮҮ УДИРДЛАГА',
      auther: 'Б.Бүжинлхам',
      price: '12000',
      image: 'assets/images/img_book_9.jpg',
      hasBasket: false,
      hasBuy: true,
    ),
  ];
}
