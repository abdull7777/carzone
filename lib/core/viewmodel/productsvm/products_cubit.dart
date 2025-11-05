import 'package:carzone/core/model/car.dart';
import 'package:carzone/core/repositories/products_repo/products_repo.dart';
import 'package:carzone/core/viewmodel/productsvm/products_state.dart';
import 'package:carzone/helpers/api_response_manager.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import '../../enums/status_enum.dart';
import '../../model/product.dart';

class ProductsCubit extends Cubit<ProductsState>{

  ProductsCubit():super(ProductsLoading());

  void loadProducts(ProductsRepo repo)async{
    // 1. التأكد من حالة التحميل
    emit(ProductsLoading());

    // 2. جلب البيانات
    ApiResponseManager result= await repo.loadProducts();

    // 3. تحليل النتيجة وتحديث الحالة
    if(result.status == ResponseStatus.success){
      // التأكد من أن البيانات هي قائمة من نوع Car
      if(result.data is List<ProductModel>){
        emit(ProductsLoaded(result.data as List<ProductModel>));
      } else {
        emit(ProductsError("خطأ: تنسيق البيانات المستلمة غير صحيح."));
      }
    } else {
      // في حالة الفشل
      emit(ProductsError(result.errorMessage ?? "فشل غير متوقع في جلب المنتجات."));
    }
  }
}
