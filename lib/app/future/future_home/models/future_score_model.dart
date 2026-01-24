import 'package:ufe/constants/constans.dart';

class FutureScoreModel {
  final String image;
  final String url;
  final String background;
  final int level;
  final int levelMinPoint;
  final int levelMaxPoint;
  final int userPoint;

  FutureScoreModel({
    required this.image,
    required this.url,
    required this.background,
    required this.level,
    required this.levelMinPoint,
    required this.levelMaxPoint,
    required this.userPoint,
  });

  bool get isEnabled {
    if (userPoint >= levelMinPoint) return true;
    return false;
  }

  double get progress {
    if (userPoint > levelMaxPoint) return 1;
    if (userPoint < levelMinPoint) return 0;
    return userPoint / levelMaxPoint;
  }
}

extension FutureScoreList on FutureScoreModel {
  static List<FutureScoreModel> getItems(int score) {
    return [
      FutureScoreModel(
        image: domain + '/resources/image/img1.jpg',
        background: 'assets/images/img_background_1.png',
        url: domain + '/api/web1',
        level: 0,
        levelMinPoint: 0,
        levelMaxPoint: 5,
        userPoint: score,
      ),
      FutureScoreModel(
        image: domain + '/resources/image/img2.jpg',
        background: 'assets/images/img_background_2.png',
        url: domain + '/api/web2',
        level: 1,
        levelMinPoint: 6,
        levelMaxPoint: 25,
        userPoint: score,
      ),
      FutureScoreModel(
        image: domain + '/resources/image/img3.jpg',
        background: 'assets/images/img_background_3.png',
        url: domain + '/api/web3',
        level: 2,
        levelMinPoint: 26,
        levelMaxPoint: 55,
        userPoint: score,
      ),
      FutureScoreModel(
        image: domain + '/resources/image/img4.jpg',
        background: 'assets/images/img_background_4.png',
        url: domain + '/api/web4',
        level: 3,
        levelMinPoint: 56,
        levelMaxPoint: 80,
        userPoint: score,
      ),
      FutureScoreModel(
        image: domain + '/resources/image/img5.jpg',
        background: 'assets/images/img_background_5.png',
        url: domain + '/api/web5',
        level: 4,
        levelMinPoint: 81,
        levelMaxPoint: 100,
        userPoint: score,
      ),
    ];
  }
}
