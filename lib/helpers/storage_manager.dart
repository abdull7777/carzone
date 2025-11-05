
import 'package:get_storage/get_storage.dart';
class StorageHelper {

  StorageHelper._();
  static StorageHelper? _storageHelper;
  static StorageHelper get getInstance{
    if(_storageHelper==null)
      _storageHelper=StorageHelper._();
    return _storageHelper!;
  }
  StorageHelper._internal();

  // 2. GetStorage Box Instance
  final GetStorage _box = GetStorage();

  // --- دوال القراءة والكتابة العامة (Wrappers) ---

  /// كتابة قيمة في التخزين
  Future<void> write(String key, dynamic value) async {
    await _box.write(key, value);
  }

  /// قراءة قيمة من التخزين
  T? read<T>(String key) {
    return _box.read(key) as T?;
  }

  /// إزالة قيمة من التخزين
  Future<void> remove(String key) async {
    await _box.remove(key);
  }

  /// تفريغ كل التخزين (استخدم بحذر!)
  Future<void> clearAll() async {
    await _box.erase();
  }

  // --- دوال خاصة ببيانات المستخدم (User Data) ---

  // المفاتيح الثابتة لتجنب الأخطاء الإملائية
  static const String _KEY_ACCESS_TOKEN = "accessToken";
  static const String _KEY_REFRESH_TOKEN = "refreshToken";
  static const String _KEY_USERNAME = "username";
  static const String _KEY_GENDER = "gender";
  static const String _KEY_EMAIL = "email";
  static const String _KEY_ID = "id";
  static const String _KEY_FIRST_NAME = "firstName";
  static const String _KEY_LAST_NAME = "lastName";
  static const String _KEY_IMAGE = "image";

  /// 1. حفظ جميع بيانات المستخدم ورموز الوصول
  Future<dynamic> saveUserData(Map<String, dynamic> data) async {
    // حفظ الرموز
    await _box.write(_KEY_ACCESS_TOKEN, data[_KEY_ACCESS_TOKEN]);
    await _box.write(_KEY_REFRESH_TOKEN, data[_KEY_REFRESH_TOKEN]);

    // حفظ بيانات الملف الشخصي
    await _box.write(_KEY_USERNAME, data[_KEY_USERNAME]);
    await _box.write(_KEY_GENDER, data[_KEY_GENDER]);
    await _box.write(_KEY_EMAIL, data[_KEY_EMAIL]);
    await _box.write(_KEY_ID, data[_KEY_ID]);
    await _box.write(_KEY_FIRST_NAME, data[_KEY_FIRST_NAME]);
    await _box.write(_KEY_LAST_NAME, data[_KEY_LAST_NAME]);
    await _box.write(_KEY_IMAGE, data[_KEY_IMAGE]);
  }

  /// 2. قراءة رمز الوصول (AccessToken)
  String? get accessToken => read<String>(_KEY_ACCESS_TOKEN);

  /// 3. قراءة اسم المستخدم (Username)
  String? get username => read<String>(_KEY_USERNAME);

  /// 4. قراءة البريد الإلكتروني (Email)
  String? get email => read<String>(_KEY_EMAIL);

  /// 5. إزالة جميع بيانات المصادقة عند تسجيل الخروج
  Future<void> clearAuthData() async {
    await remove(_KEY_ACCESS_TOKEN);
    await remove(_KEY_REFRESH_TOKEN);
    await remove(_KEY_USERNAME);
    await remove(_KEY_GENDER);
    await remove(_KEY_EMAIL);
    await remove(_KEY_ID);
    await remove(_KEY_FIRST_NAME);
    await remove(_KEY_LAST_NAME);
    await remove(_KEY_IMAGE);
  }
}