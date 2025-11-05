import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shoply/features/home/presentation/cubit/product_state.dart';
import '../../data/repositories/product_repository.dart';
import '../../data/models/product_model.dart';



class ProductCubit extends Cubit<ProductState> {
  final ProductRepository repo;
  ProductCubit(this.repo) : super(ProductInitial());

  Future<void> fetchProducts() async {
    emit(ProductLoading());
    try {
      print("hiiiii");
      final list = await repo.getAllProducts();

      emit(ProductLoaded(list));
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }
}
