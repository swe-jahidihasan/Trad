import 'package:get/get.dart';
import '../../../domain/entities/payment_entity.dart';
import '../../../domain/usecases/payment_usecase.dart';

class PaymentController extends GetxController {
  final PaymentUseCase useCase;

  PaymentController(this.useCase);

  // TODO: Add your observable variables here
  // var users = <PaymentEntity>[].obs;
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
