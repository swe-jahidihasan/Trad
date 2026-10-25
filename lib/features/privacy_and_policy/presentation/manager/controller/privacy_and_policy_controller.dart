import 'package:get/get.dart';
import '../../../domain/entities/privacy_and_policy_entity.dart';
import '../../../domain/usecases/privacy_and_policy_usecase.dart';

class PrivacyAndPolicyController extends GetxController {
  final PrivacyAndPolicyUseCase useCase;

  PrivacyAndPolicyController(this.useCase);

  // TODO: Add your observable variables here
  // var users = <PrivacyAndPolicyEntity>[].obs;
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
