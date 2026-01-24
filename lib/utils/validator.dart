enum ValidatorType {
  text,
  amount,
  phone,
  birthday,
  butNo,
  email,
  register,
  cyrillic,
  noSpecialChar,
}

class Validator {
  final List<ValidatorType> validations;
  Validator({required this.validations});

  bool isValid(String text) {
    for (final validation in validations) {
      if (_isValid(validation, text) == false) {
        return false;
      }
    }
    return true;
  }

  bool _isValid(ValidatorType type, String text) {
    late String pattern;

    switch (type) {
      case ValidatorType.text:
        pattern = r'^(?!\\s*$).+';
        break;
      case ValidatorType.amount:
        pattern = r'^[1-9][0-9]*$';
        break;
      case ValidatorType.butNo:
        pattern = r'^[0-9]{9}$';
        break;
      case ValidatorType.phone:
        pattern = r'^[0-9]{8}$';
        break;
      case ValidatorType.birthday:
        pattern = r'^[0-9]{8}$';
        break;
      case ValidatorType.email:
        pattern =
            r"^[a-zA-Z0-9.a-zA-Z0-9._%+-]{4,50}@[a-zA-Z0-9]+(?!.*\\.\\.)\.[a-zA-Z]{2,64}";
        break;
      case ValidatorType.register:
        pattern = r'^[А-Я|Ө|Ү]{2}[0-9]{8}$';
        break;
      case ValidatorType.cyrillic:
        pattern = r'^[а-яА-ЯөүӨҮёЁ-]{1,50}$';
        break;
      case ValidatorType.noSpecialChar:
        pattern = r'^[^!<>|&]+$';
        break;
    }
    RegExp regex = RegExp(pattern);
    return regex.hasMatch(text);
  }
}
