import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../data/post_model.dart';
import '../../../routes/app_pages.dart';
import '../../../services/post_api.dart';
import '../../../widgets/custom_alert_dialog.dart';
import '../../../widgets/loading.dart';

class HomeController extends GetxController {
  PostListModel posts = PostListModel.fromJson({"status": 0, "items": []});
  final box = GetStorage();
  bool homeScreen = false;

  @override
  void onReady() {
    super.onReady();
    // ✅ Tunggu frame selesai baru load data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadPost();
    });
  }

  loadPost() async {
    homeScreen = false;
    update();
    showLoading();
    PostListModel result = await PostApi().loadPostAPI();
    stopLoading();
    posts = result;
    update();

    if (posts.status == 200) {
      // sukses
    } else if (posts.status == 204) {
      print("Empty");
    } else if (posts.status == 404) {
      homeScreen = true;
      update();
    } else if (posts.status == 401) {
      box.remove("token");
      box.remove("name");
      box.remove("email");
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.offAllNamed(Routes.LOGIN);
      });
    } else {
      print("something wrong: ${posts.status}");
    }
  }

  logout() async {
    CustomAlertDialog.showPresenceAlert(
      title: "Logout System",
      message: "Apakah anda yakin akan logout dari sistem ?",
      onCancel: () => Get.back(),
      onConfirm: () async {
        Get.back();
        try {
          box.remove("token");
          box.remove("name");
          box.remove("email");
          update();
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Get.offAllNamed(Routes.LOGIN);
          });
        } catch (e) {}
      },
    );
  }
}