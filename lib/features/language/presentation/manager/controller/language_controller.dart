import 'package:get/get.dart';
import '../../../domain/entities/language_entity.dart';
import '../../../domain/usecases/language_usecase.dart';

class LanguageController extends GetxController {
  final LanguageUseCase useCase;

  LanguageController(this.useCase);

  // TODO: Add your observable variables here
  // var users = <LanguageEntity>[].obs;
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
