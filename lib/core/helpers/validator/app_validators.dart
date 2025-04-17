import 'package:flutter/cupertino.dart';

import '../translation/all_translation.dart';
import 'validators.dart';

String? Function(String?)? validate({String? text, String? title}) {
  return (value) {
    if (value!.isEmpty) {
      if (text != null) {
        return '${'please_enter_your'.tr} $text';
      } else if (title != null) {
        return title;
      }
    }
    return null;
  };
}

abstract class AppValidators {
  static final defaultValidator = validators([
    IsRequired('This field is required'.tr),
    MinLength(3, 'This field must be at least 3 characters'.tr),
  ]);

  static final phone = validators([
    IsRequired('Enter Valid Phone Number'.tr),
    IsPhoneNumber('Enter Valid Phone Number'.tr),
  ]);

  static final phoneOptional = validators([
    IsOptional(),
    IsPhoneNumber('Enter Valid Phone Number'.tr),
  ]);

  static final password = validators([
    IsRequired('Enter Valid Password'.tr),
    MinLength(6, 'Password must be at least 6 characters'.tr),
  ]);

  static FormFieldValidator<String> confirmPassword(String password) {
    return (value) {
      return validators([
        IsRequired('Enter Valid Password'.tr),
        MinLength(6, 'Password must be at least 6 characters'.tr),
        IsEqualTo('Password does not match'.tr, password),
      ])(value);
    };
  }

  static final name = validators([
    IsRequired('Enter Valid Name'.tr),
    MinLength(3, 'Name must be at least 3 characters'.tr),
  ]);
  static final email = validators([
    IsRequired('Enter Valid Email'.tr),
    IsEmail('Enter Valid Email'.tr),
  ]);
}
