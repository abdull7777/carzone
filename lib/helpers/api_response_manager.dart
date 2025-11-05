
import '../core/enums/status_enum.dart';

class ApiResponseManager<T>{
 T? data;
  ResponseStatus? status;
 String? errorMessage;
 ApiResponseManager({this.status});

 ApiResponseManager.success({required this.data,required this.status});
 ApiResponseManager.failure(
 {required this.errorMessage,this.status}
     );

 }


