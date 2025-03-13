import '../translation/all_translation.dart';
import 'validators.dart';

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

  static confirmPassword(String password) {
    return validators([
      IsRequired('Enter Valid Password'.tr),
      MinLength(6, 'Password must be at least 6 characters'.tr),
      IsEqualTo('Password does not match'.tr, password),
    ]);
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
