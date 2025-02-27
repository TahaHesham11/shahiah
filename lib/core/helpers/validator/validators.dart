class MinMath extends TextValidationRule {
  final int min;

  MinMath(this.min, [String? error]) : super(error);

  @override
  bool isValid(String input) {
    return (int.tryParse(input.trim()) ?? 0) >= min;
  }
}

class MinLength extends TextValidationRule {
  final int min;

  MinLength(this.min, [String? error]) : super(error);

  @override
  bool isValid(String input) {
    return input.trim().length >= min;
  }
}

class MaxLength extends TextValidationRule {
  final int max;

  MaxLength(this.max, [String? error]) : super(error);

  @override
  bool isValid(String input) => input.trim().length <= max;
}

class StartsWith extends TextValidationRule {
  final Pattern pattern;

  StartsWith(this.pattern, [String? error]) : super(error);

  @override
  bool isValid(String input) => input.trim().startsWith(pattern);
}

class NegativeSign extends TextValidationRule {
  NegativeSign([super.error]);

  @override
  bool isValid(String input) => input.trim() != '-';
}

class IsArabicNum extends TextValidationRule {
  IsArabicNum([super.error]);

  @override
  bool isValid(String input) => _isArabicNum(input);

  bool _isArabicNum(String input) => RegExp(r'^\d+|-\d+|-|\+').hasMatch(input);
}

class IsPhoneNumber extends TextValidationRule {
  IsPhoneNumber([super.error]);

  @override
  bool isValid(String input) => _isPhone(input);

  bool _isPhone(String input) {
    input = input.toEnglishNum();
    input = input.trim().replaceAll(' ', '');
    return RegExp(r'^5\d{8}$').hasMatch(input);
  }
}

class IsRequired extends TextValidationRule {
  IsRequired([super.error]);

  @override
  bool isValid(String input) => _isNotEmpty(input);

  bool _isNotEmpty(String? string) {
    return string?.trim().isNotEmpty ?? false;
  }
}

class IsOptional extends TextValidationRule {
  IsOptional() : super('');

  @override
  bool isValid(String input) => true;
}

///*   Abstraction   *//
abstract class TextValidationRule {
  const TextValidationRule(this.error);

  bool isValid(String input);

  final String? error;
}

String? Function(String?) validators(List<TextValidationRule> rules) {
  return (String? input) {
    if (input == null) {
      return rules.whereType<IsRequired>().first.error;
    }
    var isOptional = false;
    String? msg;
    for (final rule in rules) {
      if (rule is IsOptional && input.trim().isEmpty) isOptional = true;
      msg = rule.isValid(input) ? null : rule.error;
      if (msg != null) {
        break;
      }
    }
    if (isOptional) return null;
    return msg;
  };
}

extension ReplaceEnglish on String {
  String toArabicNum() {
    var input = this;
    const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];

    for (int i = 0; i < english.length; i++) {
      input = input.replaceAll(english[i], arabic[i]);
    }

    return input;
  }

  String toEnglishNum() {
    var input = this;
    const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];

    for (int i = 0; i < arabic.length; i++) {
      input = input.replaceAll(arabic[i], english[i]);
    }
    return input;
  }
}

///

class IsExpiryDate extends TextValidationRule {
  IsExpiryDate([super.error]);

  @override
  bool isValid(String input) {
    return _isValidExpiryDate(input);
  }

  bool _isValidExpiryDate(String input) {
    if (input.isEmpty || input.trim().isEmpty) {
      return false;
    }

    final parts = input.split('/');
    if (parts.length != 2) {
      return false;
    }

    final month = int.tryParse(parts[0]);
    final year = int.tryParse(parts[1]);

    if (month == null || year == null) {
      return false;
    }

    if (month < 1 || month > 12) {
      return false;
    }

    final now = DateTime.now();
    final expiryDate = DateTime(2000 + year, month + 1); // Assumes year is given in YY format

    return expiryDate.isAfter(now);
  }
}

class IsCVV extends TextValidationRule {
  IsCVV([super.error]);

  @override
  bool isValid(String input) {
    return _isValidCVV(input);
  }

  bool _isValidCVV(String input) {
    if (input.isEmpty || input.trim().isEmpty) {
      return false;
    }

    final cvv = int.tryParse(input);
    return cvv != null && (input.length == 3 || input.length == 4);
  }
}

class IsCardHolderName extends TextValidationRule {
  IsCardHolderName([super.error]);

  @override
  bool isValid(String input) {
    return _isValidCardHolderName(input);
  }

  bool _isValidCardHolderName(String input) {
    if (input.isEmpty || input.trim().isEmpty) {
      return false;
    }

    final regex = RegExp(r'^[a-zA-Z\s]+$');
    return regex.hasMatch(input);
  }
}

class IsCardNumber extends TextValidationRule {
  IsCardNumber([super.error]);

  @override
  bool isValid(String input) {
    return _isValidCardNumber(input);
  }

  bool _isValidCardNumber(String input) {
    if (input.isEmpty || input.trim().isEmpty) {
      return false;
    }

    input = input.replaceAll(' ', ''); // Remove any spaces
    final regex = RegExp(r'^[0-9]{13,19}$'); // Card number length varies between 13 and 19 digits

    if (!regex.hasMatch(input)) {
      return false;
    }

    return _lunchCheck(input);
  }

  bool _lunchCheck(String cardNumber) {
    int sum = 0;
    bool alternate = false;

    for (int i = cardNumber.length - 1; i >= 0; i--) {
      int n = int.parse(cardNumber[i]);

      if (alternate) {
        n *= 2;
        if (n > 9) {
          n -= 9;
        }
      }

      sum += n;
      alternate = !alternate;
    }

    return sum % 10 == 0;
  }
}
