// Copyright 2023, the hatemragab project author.
// All rights reserved. Use of this source code is governed by a
// MIT license that can be found in the LICENSE file.

import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = Routes.home;

  static List<GetPage<dynamic>> routes({
    required ValueChanged<ThemeMode> onThemeModeChanged,
  }) => [
    GetPage(
      name: _Paths.home,
      page: () => HomeView(onThemeModeChanged: onThemeModeChanged),
      binding: HomeBinding(),
    ),
  ];
}
