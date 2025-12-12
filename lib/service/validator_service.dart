class ValidatorService {
  // * email
  // * password

  static String? emailValidator(String? content) {
    if (content == null || content.isEmpty) {
      return 'Malumot kiriting';
    } else if (RegExp(
          r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
        ).hasMatch(content) ==
        false) {
      return 'emailni togri kiriting [@gmail.com]';
    }
  }

  static String? passWordValidator(String? content) {
    if (content == null || content.isEmpty) {
      return 'Malumot kiriting';
    } else if (content.length < 8) {
      return 'kamida 8 ta raqam yoki harf bolishi shart';
    }
  }
}
