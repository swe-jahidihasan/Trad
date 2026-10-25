import 'package:get/get.dart';
import '../../../domain/entities/navbar_entity.dart';
import '../../../domain/usecases/navbar_usecase.dart';

class NavbarController extends GetxController {
  // final NavbarUseCase useCase;

  // NavbarController(this.useCase);

  // TODO: Add your observable variables here

   var _selectedIndex = 0.obs;

   int get selectedIndex => _selectedIndex.value;


   void onItemTapped(int index){
     _selectedIndex.value = index;
   }



}
