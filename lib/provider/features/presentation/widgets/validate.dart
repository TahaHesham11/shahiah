import '../../../../core/helpers/translation/all_translation.dart';

String? Function(String?)? validate({
  String? text,
  String? title,
}) {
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
