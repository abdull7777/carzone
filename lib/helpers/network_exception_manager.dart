import 'package:dio/dio.dart';

class NetWorkExceptionManager{
  static  validateException(DioException exception){

    switch(exception.type){
      case DioExceptionType.connectionTimeout:return "انتهت مدة الاتصال";
      case DioExceptionType.badCertificate:return "الاتصال المحدد غير آمن";

      case DioExceptionType.badResponse:
        final statusCode = exception.response?.statusCode;
        final responseData = exception.response?.data;

        if (statusCode != null) {
          // معالجة أخطاء السيرفر المحددة
          switch (statusCode) {
            case 400: // Bad Request (قد يتضمن أخطاء التحقق مثل بيانات غير صالحة)
            // فحص ما إذا كان السيرفر قد أرسل رسالة خطأ محددة في جسم الاستجابة
              if (responseData is Map && responseData.containsKey('message')) {
                // إذا كان الخادم يرسل رسالة مثل: {"message": "Email already exists"}
                return responseData['message'].toString();
              }
              return "طلب غير صالح (400). يرجى التحقق من البيانات المدخلة.";

            case 401: // Unauthorized
              return "بيانات الاعتماد غير صحيحة. يرجى التحقق من البريد وكلمة المرور.";

            case 409: // Conflict (شائع لبيانات موجودة مثل تكرار البريد الإلكتروني)
              if (responseData is Map && responseData.containsKey('message')) {
                return responseData['message'].toString();
              }
              return "البريد الإلكتروني مستخدم بالفعل أو يوجد تعارض في البيانات.";

            case 500: // Internal Server Error
              return "خطأ داخلي في السيرفر (500). يرجى المحاولة لاحقًا.";

            default:
              return "استجابة غير متوقعة من السيرفر: حالة ($statusCode)";
          }
        }
        return "استجابة غير مكتملة أو غير صالحة من السيرفر.";

      case DioExceptionType.cancel: return "تم إلغاء الطلب.";
      case DioExceptionType.unknown: return "خطأ اتصال غير معروف.";
      case DioExceptionType.receiveTimeout: return "انتهت مهلة استقبال البيانات.";
      case DioExceptionType.sendTimeout: return "انتهت مهلة إرسال البيانات.";

      default:return "خطأ ف السيرفر";
    }
  }


}