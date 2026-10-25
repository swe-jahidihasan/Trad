import 'package:get/get.dart';
import '../../../domain/entities/my_products_entity.dart';
import '../../../domain/usecases/my_products_usecase.dart';

class MyProductsController extends GetxController {
  final MyProductsUseCase useCase;

  MyProductsController(this.useCase);

  // TODO: Add your observable variables here
  // var users = <MyProductsEntity>[].obs;
  // var isLoading = false.obs;
  // var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // TODO: Call initial methods here
    // fetchData();
  }

  // TODO: Add your controller methods here
  // Future<void> fetchData() async {
  //   isLoading.value = true;
  //   errorMessage.value = '';
  //
  //   final result = await useCase.getUsers(); // Update method name as needed
  //
  //   result.fold(
  //     (failure) => errorMessage.value = failure.message,
  //     (data) => users.value = data,
  //   );
  //
  //   isLoading.value = false;
  // }
}
