import 'package:carzone/core/enums/status_enum.dart';
import 'package:carzone/helpers/api_response_manager.dart';
import 'package:carzone/helpers/network_exception_manager.dart';
import 'package:dio/dio.dart';

class HttpManager {
  Dio _apiCinnection = Dio();

  HttpManager._();

  static HttpManager? _instance;

  static HttpManager get getInstance {
    if (_instance == null)
      _instance = HttpManager._();
    return _instance!;
  }

  Future<Response>getRequest({required String url,Map<String, dynamic>?headers})async{
    _apiCinnection.options.headers = headers;
    return await  _apiCinnection.get(url);
  }

  Future<ApiResponseManager> apiServicePost(String path,
      { Map<String, dynamic>?headers, data,}) async {
    try {
      _apiCinnection.options.headers = headers;
      Response res = await _apiCinnection.post(path, data: data);
      return ApiResponseManager.success(
          data: res.data, status: ResponseStatus.success);
    } on DioException catch (e) {
      return ApiResponseManager.failure(
          errorMessage: NetWorkExceptionManager.validateException(e));
    }
    catch (e) {
      return ApiResponseManager.failure(
          errorMessage: e.toString(), status: ResponseStatus.failure);
    }
  }

}

