import 'package:flutter/material.dart';
import 'package:flutter_crud_api/app/utils/app.color.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';
import '../../../widgets/no_data.dart';
import '../../../widgets/no_network.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (controller) => Scaffold(
        extendBody: true,
        body: controller.homeScreen == false
            ? SafeArea(
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 36),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 16),

                      // Section 1 - Welcome Back
                      Container(
                        margin: EdgeInsets.only(bottom: 16),
                        width: MediaQuery.of(context).size.width,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  ClipOval(
                                    child: SizedBox(
                                      width: 42,
                                      height: 42,
                                      child: Image.network(
                                        "https://ui-avatars.com/api/?name=${controller.box.read('name') ?? 'User'}/",
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Selamat datang kembali",
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: AppColor.secondarySoft,
                                          ),
                                        ),
                                        SizedBox(height: 4),
                                        Text(
                                          controller.box.read('name') ?? 'User',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontFamily: 'poppins',
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 8),
                            InkWell(
                              onTap: () => controller.logout(),
                              child: Text(
                                "Logout",
                                style: TextStyle(color: AppColor.primary),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Section 2 - Card
                      Container(
                        width: MediaQuery.of(context).size.width,
                        padding: EdgeInsets.only(
                            left: 24, top: 24, right: 24, bottom: 16),
                        decoration: BoxDecoration(
                          color: AppColor.primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              controller.box.read('email') ?? '-',
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: 'poppins',
                                fontWeight: FontWeight.w500,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 20),
                            Container(
                              width: MediaQuery.of(context).size.width,
                              padding: EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 16,
                              ),
                              decoration: BoxDecoration(
                                color: AppColor.primarySoft,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Container(
                                          margin: EdgeInsets.only(bottom: 6),
                                          child: Text(
                                            "Jumlah Todo",
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          controller.posts.status == 200
                                              ? "${controller.posts.items?.length ?? 0}"
                                              : "0",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 14),

                      // Section 3 - Header List
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "List Todo Terbaru",
                            style: TextStyle(
                              fontFamily: "poppins",
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextButton(
                            onPressed: () => Get.toNamed(Routes.ALL_POST),
                            child: Text("Tampilkan semua"),
                            style: TextButton.styleFrom(
                              foregroundColor: AppColor.primary,
                            ),
                          ),
                        ],
                      ),

                      // Section 4 - List Todo
                      controller.posts.status == 200
                          ? ListView.separated(
                              itemCount: controller.posts.items?.length ?? 0,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              separatorBuilder: (context, index) =>
                                  SizedBox(height: 16),
                              itemBuilder: (context, index) {
                                var postData = controller.posts.items![index];
                                return InkWell(
                                  onTap: () => Get.toNamed(
                                    Routes.DETAIL_POST,
                                    arguments: {
                                      "id": "${postData.id}",
                                      "title": "${postData.title}",
                                      "content": "${postData.content}",
                                    },
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                  child: Container(
                                    width: MediaQuery.of(context).size.width,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        width: 1,
                                        color: AppColor.primaryExtraSoft,
                                      ),
                                    ),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 24, vertical: 20),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          postData.title ?? "-",
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(height: 4),
                                        Text(
                                          postData.content ?? "-",
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: AppColor.secondarySoft,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 2,
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            )
                          : NoData(),

                      SizedBox(height: 80),
                    ],
                  ),
                ),
              )
            : SafeArea( // ✅ tambah SafeArea
                child: NoNetwork(onInit: controller.loadPost),
              ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => Get.toNamed(Routes.ADD_POST),
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}