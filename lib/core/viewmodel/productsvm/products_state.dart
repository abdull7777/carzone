

import '../../model/product.dart';

abstract class ProductsState {


}
class ProductsLoading extends ProductsState{}
class ProductsLoaded extends ProductsState{

  List<ProductModel>items;
  ProductsLoaded(this.items);

}
class ProductsError extends ProductsState{
  late String message;
  ProductsError(this.message);
}