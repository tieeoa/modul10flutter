import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../data/user_model.dart';
import '../../../routes/app_pages.dart';
import '../../../services/auth_api.dart';

class StartController extends GetxController {
  UserModel? userModel;
  final box = GetStorage();
  bool startScreen = false;

  @override
  void onReady() {
    super.onReady();
    // ✅ Tunggu frame selesai render baru jalankan autoLogin
    WidgetsBinding.instance.addPostFrameCallback((_) {
      autoLogin();
    });
  }

  autoLogin() async {
    startScreen = false;
    update();
    if (box.hasData("token") == true) {
      userModel = await AuthApi().checkTokenApi(box.read("token"));
      if (userModel!.status == 200) {
        // ✅ Bungkus navigasi dengan postFrameCallback
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Get.offAllNamed(Routes.HOME);
        });
      } else if (userModel!.status == 404) {
        startScreen = true;
        update();
      } else {
        box.erase();
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Get.offAllNamed(Routes.LOGIN);
        });
      }
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.offAllNamed(Routes.LOGIN);
      });
    }
  }
}