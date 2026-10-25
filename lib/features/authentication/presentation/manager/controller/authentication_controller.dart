import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../domain/usecases/authentication_usecase.dart';

class AuthenticationController extends GetxController {
  final AuthenticationUseCase useCase;
  AuthenticationController(this.useCase);

/// =============== controller ==================================
  final emailCtr = TextEditingController();
  final passwordCtr = TextEditingController();


  // TODO: Add your observable variables here
  var _isRememberMe = false.obs;
  var _isPasswordVisible = false.obs;


  /// =============== getter variable ================
  bool get rememberMe => _isRememberMe.value;
  bool get isPasswordVisible => _isPasswordVisible.value;



  void toggleRemember() {
    _isRememberMe.value = !_isRememberMe.value;
  }

  void togglePasswordVisibility() {
    _isPasswordVisible.value = !_isPasswordVisible.value;
  }




  // validation
  String? emailValidation(String? value) {
    if (value == null || value.isEmpty) {
      return "Email is required";
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value.trim())) {
      return "please enter your valid email";
    }
    return null;
  }

  String? passwordValidation(String? value) {
    if (value == null || value.isEmpty) {
      return "password is required";
    }
    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }
    return null;
  }





  /// ============== controller dispose =================
  @override
  void onClose() {
    emailCtr.dispose();
    passwordCtr.dispose();
    // TODO: implement onClose
    super.onClose();
  }
}
