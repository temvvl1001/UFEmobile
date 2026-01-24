import 'package:rxdart/subjects.dart';
import 'package:ufe/app/graduated/graduated_info/models/graduated_info_occupation_model.dart';
import 'package:ufe/client/consumer_client.dart';
import 'package:ufe/config/io_bloc.dart';
import 'package:ufe/models/user_dao.dart';
import 'package:ufe/models/user_model.dart';
import 'package:intl/intl.dart';
import 'package:ufe/utils/validator.dart';

class FutureInfoBloc extends IOBloc {
  final successSubj = PublishSubject<String>();
  final validSubj = BehaviorSubject<bool>();
  final UserModel user;
  final genderList = [
    "Эрэгтэй",
    "Эмэгтэй",
  ];
  final occupation = GraduatedInfoOccupationData.data;
  bool shouldUpdateUser = false;

  FutureInfoBloc({required this.user}) {
    isValid();
  }

  @override
  dispose() {
    successSubj.close();
    validSubj.close();
    super.dispose();
  }

  String get getGender {
    return user.gender == 'male' ? genderList[0] : genderList[1];
  }

  String get getRegister {
    return user.regNo;
  }

  String get getEndDate {
    if (user.endDate.length == 8) {
      final year = user.endDate.substring(0, 4);
      final month = user.endDate.substring(4, 6);
      final day = user.endDate.substring(6, 8);
      return '$year-$month-$day';
    } else {
      return '';
    }
  }

  String get getBirthday {
    if (user.birthdate.length == 8) {
      final year = user.birthdate.substring(0, 4);
      final month = user.birthdate.substring(4, 6);
      final day = user.birthdate.substring(6, 8);
      return '$year-$month-$day';
    } else {
      return '';
    }
  }

  DateTime get getEndDateTime {
    return getEndDate.isEmpty
        ? DateFormat('yyyy-MM-dd').parse(
            DateFormat('yyyy-MM-dd').format(DateTime.now()),
          )
        : DateFormat('yyyy-MM-dd').parse(getEndDate);
  }

  DateTime get getBirthdayTime {
    return getBirthday.isEmpty
        ? DateFormat('yyyy-MM-dd').parse(
            DateFormat('yyyy-MM-dd').format(DateTime.now()),
          )
        : DateFormat('yyyy-MM-dd').parse(getBirthday);
  }

  setLastname(String text) {
    user.lastName = text;
    isValid();
  }

  setFirstname(String text) {
    user.firstName = text;
    isValid();
  }

  setGender(String text) {
    user.gender = text == genderList[0] ? 'male' : 'female';
    isValid();
  }

  setBirthday(DateTime date) {
    user.birthdate = DateFormat('yyyyMMdd').format(date);
    isValid();
  }

  setRegister(String text) {
    // print(text);
    user.regNo = text;
    isValid();
  }

  setPhone(String text) {
    user.phonenumber = text;
    isValid();
  }

  setEmail(String text) {
    user.email = text;
    isValid();
  }

  setButNo(String text) {
    user.butNo = text;
    isValid();
  }

  setOccupation(String text) {
    user.occupation = text;
    isValid();
  }

  sendInfo() async {
    loadingSubjc.add(true);
    final _response = await ConsumerClient().registerUser(user);
    loadingSubjc.add(false);

    if (_response.isSuccess) {
      shouldUpdateUser = true;
      successSubj.add('Таны мэдээллийг амжилттай шинэчиллээ');
    } else {
      showErrorSubjc.add(_response.message);
    }
  }

  getUser() async {
    final _response = await ConsumerClient().getUser();

    if (_response.isSuccess) {
      final user = UserModel.fromJson(_response.data);
      await UserDao().deleteAll();
      await UserDao().insert(user);
    }
  }

  isValid() {
    if (Validator(validations: [ValidatorType.text]).isValid(user.lastName) &&
        Validator(validations: [ValidatorType.text]).isValid(user.firstName) &&
        Validator(validations: [ValidatorType.text]).isValid(user.gender) &&
        Validator(validations: [ValidatorType.birthday])
            .isValid(user.birthdate) &&
        Validator(validations: [ValidatorType.register]).isValid(user.regNo) &&
        Validator(validations: [ValidatorType.phone])
            .isValid(user.phonenumber) &&
        Validator(validations: [ValidatorType.email]).isValid(user.email) &&
        Validator(validations: [ValidatorType.butNo]).isValid(user.butNo) &&
        Validator(validations: [ValidatorType.text]).isValid(user.occupation))
      validSubj.add(true);
    else
      validSubj.add(false);
  }
}
