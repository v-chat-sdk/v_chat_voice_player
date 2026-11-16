// Copyright 2023, the hatemragab project author.
// All rights reserved. Use of this source code is governed by a
// MIT license that can be found in the LICENSE file.

import 'package:material_ui/material_ui.dart';

import 'colors.dart';

class S {
  static List<BoxShadow> innerBoxShadow() => [
    BoxShadow(color: Colors.black.withValues(alpha: .13)),
    BoxShadow(
      color: Colors.grey.shade200,
      spreadRadius: -16.0,
      offset: const Offset(0, 30),
      blurRadius: 40.0,
    ),
    BoxShadow(
      color: Colors.grey.shade200,
      spreadRadius: -16.0,
      offset: const Offset(-40, 0),
      blurRadius: 40.0,
    ),
    BoxShadow(
      color: Colors.grey.shade200,
      spreadRadius: -16.0,
      offset: const Offset(40, 0),
      blurRadius: 40.0,
    ),
  ];

  static double radius38(BuildContext context) =>
      S.min(38, MediaQuery.of(context).size.width * .08);

  static BoxShadow boxShadow(
    BuildContext context, {
    double opacity = .2,
    Color color = Colors.black87,
  }) => BoxShadow(
    color: color.withValues(alpha: opacity),
    offset: const Offset(0, 18),
    blurRadius: 31,
    spreadRadius: 4.7,
  );

  static List<BoxShadow> pinkShadow({Color? shadow}) => [
    BoxShadow(
      color: shadow ?? AppColors.pink300,
      blurRadius: 56,
      spreadRadius: .4,
      offset: const Offset(0, 13),
    ),
  ];

  static double min(double a, double b) => a > b ? b : a;
  static double w(Size? s) => s!.width;
  static double h(Size? s) => s!.height;
}
