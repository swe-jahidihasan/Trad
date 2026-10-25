import 'package:get/get.dart';
import '../../../domain/entities/notification_entity.dart';
import '../../../domain/usecases/notification_usecase.dart';

class NotificationController extends GetxController {
  final NotificationUseCase useCase;

  NotificationController(this.useCase);

  // TODO: Add your observable variables here
  // var users = <NotificationEntity>[].obs;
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
