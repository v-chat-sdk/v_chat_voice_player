// Copyright 2023, the hatemragab project author.
// All rights reserved. Use of this source code is governed by a
// MIT license that can be found in the LICENSE file.

import 'dart:async';

import 'package:get/get.dart';
import 'package:v_chat_voice_player/v_chat_voice_player.dart';
import 'package:v_platform/v_platform.dart';

class MsgVoiceControllersModel {
  final String id;
  final VVoiceMessageController controller;

  const MsgVoiceControllersModel(this.id, this.controller);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MsgVoiceControllersModel &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

class HomeController extends GetxController {
  final _voiceControllers = <MsgVoiceControllersModel>[];

  VVoiceMessageController getVoiceController({
    required String id,
    required VPlatformFile audioSource,
    required Duration maxDuration,
  }) {
    final item = _voiceControllers.firstWhereOrNull(
      (element) => element.id == id,
    );
    if (item == null) {
      final controller = VVoiceMessageController(
        id: id,
        audioSrc: audioSource,
        maxDuration: maxDuration,
        onComplete: onComplete,
        onPause: (id) {},
        onPlaying: onPlaying,
      );
      _voiceControllers.add(MsgVoiceControllersModel(id, controller));
      return controller;
    }
    return item.controller;
  }

  void onComplete(String id) {
    // Showcase previews are independent; completion should not start another
    // card unexpectedly.
  }

  void onPlaying(String id) {
    for (var e in _voiceControllers) {
      if (e.id != id) {
        if (e.controller.value.isPlaying) {
          unawaited(e.controller.pause());
        }
      }
    }
  }

  @override
  void onClose() {
    for (final item in _voiceControllers) {
      item.controller.dispose();
    }
    _voiceControllers.clear();
    super.onClose();
  }
}
