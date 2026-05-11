import 'package:flutter/material.dart';
import 'package:flutter_crud_api/app/modules/edit_post/controllers/edit_post_controller.dart';
import 'package:flutter_crud_api/app/utils/app.color.dart';
import 'package:flutter_crud_api/app/widgets/custom_input.dart';
import 'package:get/get.dart';

class EditPostView extends GetView<EditPostController> {
  const EditPostView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Edit Post',
          style: TextStyle(
            color: AppColor.secondary,
            fontSize: 14,
          ),
        ),
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back, color: AppColor.secondary),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Container(
            width: MediaQuery.of(context).size.width,
            height: 1,
            color: AppColor.secondaryExtraSoft,
          ),
        ),
      ),
      body: ListView(
        shrinkWrap: true,
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.all(20),
        children: [
          CustomInput(
            controller: controller.titleC,
            label: 'Nama Post',
            hint: 'Berita Terkini',
          ),
          CustomInput(
            controller: controller.contentC,
            label: 'Kontent Post',
            hint: 'Ini contoh content post',
          ),
          SizedBox(height: 32),
          Obx(
            () => ElevatedButton(
              onPressed: () {
                if (controller.isLoading.isFalse) {
                  controller.editPost();
                }
              },
              child: Text(
                controller.isLoading.isFalse ? 'Edit Post' : 'Loading...',
                style: TextStyle(fontSize: 16),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.primary,
                padding: EdgeInsets.symmetric(vertical: 18),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}