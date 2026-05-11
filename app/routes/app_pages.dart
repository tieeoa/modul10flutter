import 'package:flutter_crud_api/app/modules/add_post/bindings/add_post_binding.dart';
import 'package:flutter_crud_api/app/modules/add_post/views/add_post_view.dart';
import 'package:flutter_crud_api/app/modules/all_post/bindings/all_post_binding.dart';
import 'package:flutter_crud_api/app/modules/all_post/views/all_post_view.dart';
import 'package:flutter_crud_api/app/modules/detail_post/bindings/detail_post_binding.dart';
import 'package:flutter_crud_api/app/modules/detail_post/views/detail_post_view.dart';
import 'package:flutter_crud_api/app/modules/edit_post/bindings/edit_post_binding.dart';
import 'package:flutter_crud_api/app/modules/edit_post/views/edit_post_view.dart';
import 'package:flutter_crud_api/app/modules/home/bindings/home_binding.dart';
import 'package:flutter_crud_api/app/modules/home/views/home_view.dart';
import 'package:flutter_crud_api/app/modules/login/bindings/login_binding.dart';
import 'package:flutter_crud_api/app/modules/login/views/login_view.dart';
import 'package:flutter_crud_api/app/modules/register/bindings/register_binding.dart';
import 'package:flutter_crud_api/app/modules/register/views/register_view.dart';
import 'package:flutter_crud_api/app/modules/start/bindings/start_binding.dart';
import 'package:flutter_crud_api/app/modules/start/views/start_view.dart';
import 'package:get/get.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.START;

  static final routes = [
    GetPage(
      name: _Paths.START,
      page: () => StartView(),
      binding: StartBinding(),
    ),
    GetPage(
      name: _Paths.HOME,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER,
      page: () => RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: _Paths.ALL_POST,
      page: () => AllPostView(),
      binding: AllPostBinding(),
    ),
    GetPage(
      name: _Paths.ADD_POST,
      page: () => AddPostView(),
      binding: AddPostBinding(),
    ),
    GetPage(
      name: _Paths.DETAIL_POST,
      page: () => DetailPostView(),
      binding: DetailPostBinding(),
    ),
    GetPage(
      name: _Paths.EDIT_POST,
      page: () => EditPostView(),
      binding: EditPostBinding(),
    ),
  ];
}