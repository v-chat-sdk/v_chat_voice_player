// Copyright 2023, the hatemragab project author.
// All rights reserved. Use of this source code is governed by a
// MIT license that can be found in the LICENSE file.

import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/scheduler.dart';
import 'package:v_platform/v_platform.dart';

import 'helpers/play_status.dart';
import 'helpers/voice_state_manager.dart';
import 'voice_state_model.dart';
import 'services/voice_cache_service.dart';
import 'services/voice_vlc_service.dart';
import 'services/voice_audio_service.dart';

/// A controller for handling voice message playback following ValueNotifier best practices.
/// This controller manages all voice player state and provides a clean API for the UI.
///
/// The controller has been refactored to use separate service classes for better separation
/// of concerns and improved readability.
class VVoiceMessageController extends ValueNotifier<VoiceStateModel>
    implements TickerProvider {
  /// The source of the audio file.
  final VPlatformFile audioSrc;

  /// Callback function when playback completes.
  final ValueChanged<String>? onComplete;

  /// Callback function when playback starts.
  final ValueChanged<String>? onPlaying;

  /// Callback function when playback is paused.
  final ValueChanged<String>? onPause;

  /// Callback invoked when a playback operation fails.
  final void Function(String message, Object error)? onError;

  /// The unique identifier for the voice message.
  final String id;

  // Service dependencies
  final _cacheService = VoiceCacheService();
  final _vlcService = VoiceVlcService();
  late final VoiceAudioService _audioService;

  // Internal state tracking
  Duration _currentDuration = Duration.zero;
  Duration _maxDuration = const Duration(minutes: 25);
  PlayStatus _playStatus = PlayStatus.init;
  PlaySpeed _speed = PlaySpeed.x1;
  bool _isSeeking = false;
  bool _wasPlayingBeforeSeek = false;
  bool _isListened = false;
  bool _isCompleting = false;
  bool _isDisposed = false;
  Future<void>? _disposeFuture;

  /// Creates a new [VVoiceMessageController] with proper initialization
  VVoiceMessageController({
    required this.id,
    required this.audioSrc,
    Duration? maxDuration,
    this.onComplete,
    this.onPause,
    this.onPlaying,
    this.onError,
  }) : assert(
         maxDuration == null || !maxDuration.isNegative,
         'maxDuration cannot be negative',
       ),
       super(VoiceStateModel.initial(maxDuration: maxDuration, id: id)) {
    _maxDuration = maxDuration ?? const Duration(minutes: 25);
    _initializeController();
  }

  /// Initializes the controller and services
  void _initializeController() {
    _setupAudioService();
    _updateState(); // Initial state update
  }

  /// Sets up the audio service with event callbacks
  void _setupAudioService() {
    _audioService = VoiceAudioService(
      onPositionChanged: _handlePositionChanged,
      onStateChanged: _handlePlayerStateChanged,
      onDurationChanged: _handleDurationChanged,
      onError: _handleError,
    );
  }

  /// Initializes and starts audio playback
  Future<void> initAndPlay() async {
    if (_isDisposed || _playStatus == PlayStatus.downloading) {
      return;
    }

    _setPlaybackState(PlayStatus.downloading);

    try {
      if (_vlcService.isVlcRequired(audioSrc)) {
        await _initAndPlayVlc();
      } else {
        await _initAndPlayAudio();
      }
    } catch (error) {
      if (_isDisposed) return;
      _setPlaybackState(PlayStatus.downloadError);
      _handleError('Error initializing and playing audio', error);
    }
  }

  /// Pauses the audio playback
  void pausePlaying() {
    unawaited(pause());
  }

  /// Pauses playback and completes after the native player has paused.
  Future<void> pause() async {
    if (_isDisposed) return;

    try {
      if (_vlcService.isVlcRequired(audioSrc)) {
        await _vlcService.pause();
      } else {
        await _audioService.pause();
      }
    } catch (error) {
      _handleError('Error pausing playback', error);
      return;
    }

    if (_isDisposed) return;
    _setPlaybackState(PlayStatus.pause);
    onPause?.call(id);
  }

  /// Resumes the audio playback from current position
  Future<void> _resumePlayback() async {
    if (_isDisposed) return;

    try {
      if (_vlcService.isVlcRequired(audioSrc)) {
        await _vlcService.play();
      } else {
        await _audioService.play();
      }
      if (_isDisposed) return;
      _isListened = true;
      _setPlaybackState(PlayStatus.playing);
      onPlaying?.call(id);
    } catch (error) {
      if (_isDisposed) return;
      _handleError('Error resuming playback', error);
      _setPlaybackState(PlayStatus.pause);
    }
  }

  /// Seeks the audio playback to the specified duration
  /// Restores the previous playback state after seeking
  Future<void> onSeek(Duration duration) async {
    if (_isDisposed) return;

    final wasPlayingBeforeSeeking = _wasPlayingBeforeSeek;
    final targetDuration = _clampDuration(duration);

    _isSeeking = false;
    _currentDuration = targetDuration;
    _updateState();

    try {
      if (_vlcService.isVlcRequired(audioSrc)) {
        await _vlcService.seekTo(targetDuration);
      } else {
        await _audioService.seek(targetDuration);
      }

      // Add a small delay to ensure seek operation is completed
      await Future.delayed(const Duration(milliseconds: 100));

      // Restore the previous playback state
      if (!_isDisposed && wasPlayingBeforeSeeking && !value.isPlaying) {
        await _resumePlayback();
      }
    } catch (error) {
      _handleError('Error during seek operation', error);
    } finally {
      // Reset the seeking state flag
      _wasPlayingBeforeSeek = false;
    }
  }

  /// Called when the user starts interacting with the playback slider
  /// Remembers the current playback state and pauses if playing
  void onChangeSliderStart(double x) {
    if (_isDisposed) return;

    final wasPlaying = value.isPlaying;
    _isSeeking = true;
    _wasPlayingBeforeSeek = wasPlaying;
    _updateState();

    if (wasPlaying) {
      unawaited(pause());
    }
  }

  /// Updates the current playback position while the user is interacting with the slider
  void onChanging(double value) {
    if (_isDisposed) return;
    _currentDuration = _clampDuration(Duration(milliseconds: value.round()));
    _updateState();
  }

  /// Changes the playback speed to the next available speed option
  Future<void> changeSpeed() async {
    if (_isDisposed) return;
    final nextSpeed = _speed.next;

    try {
      if (_vlcService.isVlcRequired(audioSrc)) {
        await _vlcService.setPlaybackSpeed(nextSpeed.getSpeed);
      } else {
        await _audioService.setPlaybackRate(nextSpeed.getSpeed);
      }
    } catch (error) {
      _handleError('Error changing playback speed', error);
      return;
    }

    if (_isDisposed) return;
    _speed = nextSpeed;
    _updateState();
  }

  @override
  void dispose() {
    if (_isDisposed) return;

    _isDisposed = true;
    super.dispose();
    _disposeFuture = _cleanupResources();
  }

  /// Disposes the controller and waits for native playback resources to close.
  ///
  /// Flutter widgets may continue to call [dispose], while owners that need a
  /// deterministic shutdown can await this method directly.
  Future<void> close() {
    if (!_isDisposed) dispose();
    return _disposeFuture ?? Future<void>.value();
  }

  // Private audio playback methods
  Future<void> _initAndPlayAudio() async {
    await _audioService.setSource(audioSrc);
    if (_isDisposed) return;

    if (_currentDuration != Duration.zero) {
      await _audioService.seek(_currentDuration);
      if (_isDisposed) return;
    }

    await _audioService.play();
    await _audioService.setPlaybackRate(_speed.getSpeed);
    if (_isDisposed) return;
    _isListened = true;
    _setPlaybackState(PlayStatus.playing);
    onPlaying?.call(id);
  }

  // Private VLC methods
  Future<void> _initAndPlayVlc() async {
    final path = await _cacheService.getFileFromCache(audioSrc);
    if (_isDisposed) return;
    await _vlcService.initializeAndPlay(path);
    if (_isDisposed) return;
    await _vlcService.setPlaybackSpeed(_speed.getSpeed);
    if (_isDisposed) return;
    _isListened = true;
    _setPlaybackState(PlayStatus.playing);
    onPlaying?.call(id);
  }

  // Private event handlers
  Future<void> _handlePositionChanged(Duration position) async {
    if (!_isDisposed && !_isSeeking) {
      _currentDuration = position;
      _updateState();

      if (position >= _maxDuration) {
        await _handlePlaybackCompletion();
      }
    }
  }

  Future<void> _handlePlayerStateChanged(PlayerState state) async {
    if (_isDisposed || _isCompleting) return;

    switch (state) {
      case PlayerState.playing:
        if (_playStatus != PlayStatus.playing) {
          _setPlaybackState(PlayStatus.playing);
        }
        break;
      case PlayerState.paused:
        if (_playStatus != PlayStatus.pause) {
          _setPlaybackState(PlayStatus.pause);
        }
        break;
      case PlayerState.stopped:
        if (_playStatus != PlayStatus.stop) {
          _setPlaybackState(PlayStatus.stop);
        }
        break;
      case PlayerState.completed:
        await _handlePlaybackCompletion();
        break;
      case PlayerState.disposed:
        break;
    }
  }

  Future<void> _handleDurationChanged(Duration duration) async {
    if (!_isDisposed && duration > Duration.zero) {
      _maxDuration = duration;
      _updateState();
    }
  }

  Future<void> _handlePlaybackCompletion() async {
    if (_isDisposed || _isCompleting) return;
    _isCompleting = true;

    try {
      if (_vlcService.isVlcRequired(audioSrc)) {
        await _vlcService.stop();
        await _vlcService.seekTo(Duration.zero);
      } else {
        await _audioService.stop();
      }

      if (_isDisposed) return;
      _currentDuration = Duration.zero;
      _setPlaybackState(PlayStatus.init);
      onComplete?.call(id);
    } catch (error) {
      _handleError('Error completing playback', error);
    } finally {
      _isCompleting = false;
    }
  }

  void _setPlaybackState(PlayStatus status) {
    if (_isDisposed) return;
    _playStatus = status;
    _updateState();
  }

  void _updateState() {
    if (_isDisposed) return;
    value = VoiceStateManager.createUpdatedState(
      playStatus: _playStatus,
      speed: _speed,
      isSeeking: _isSeeking,
      currentDuration: _currentDuration,
      maxDuration: _maxDuration,
      isListened: _isListened,
    );
  }

  void _handleError(String message, Object error) {
    if (kDebugMode) {
      debugPrint('$message: $error');
    }
    onError?.call(message, error);
  }

  Future<void> _cleanupResources() async {
    try {
      await _audioService.dispose();
    } catch (error) {
      _handleError('Error disposing audio service', error);
    }
    try {
      await _vlcService.dispose();
    } catch (error) {
      _handleError('Error disposing VLC service', error);
    }
  }

  Duration _clampDuration(Duration duration) {
    if (duration < Duration.zero) return Duration.zero;
    if (duration > _maxDuration) return _maxDuration;
    return duration;
  }

  @override
  Ticker createTicker(TickerCallback onTick) => Ticker(onTick);
}
