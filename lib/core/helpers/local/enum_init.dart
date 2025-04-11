abstract class Enum<T> {
  final T _value;

  const Enum(this._value);

  T get value => _value;
}

class CachingKey extends Enum<String> {
  const CachingKey(super.val);
  static const String token = 'token';
  static const String isLogged = 'isLogged';
  static const String userData = 'userData';
  static const String isOnBoarding = 'isOnBoarding';
  static const String lang = 'lang';
  static const String userType = 'userType';
}
