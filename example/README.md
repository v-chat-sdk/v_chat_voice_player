# V Chat Voice Player playground

The playground compares voice-message player styles side by side. Filter the catalog, switch the light or dark theme, and play the same recording as a waveform or slider. Open a card to inspect and copy its Flutter configuration.

## Run the example

Use Flutter 3.50.0 or later with Dart 3.14.x or a newer Dart 3 release. The example uses the local package and resolves its shared dependencies from pub.dev.

From `v_chat_voice_player`:

```sh
cd example
flutter pub get
flutter run -d chrome
```

The playback cards use a remote MP3 and require internet access. The audio input section shows how apps can also supply a local file or in-memory bytes.

The example's [home view](lib/app/modules/home/views/home_view.dart) composes the playground. The [showcase catalog](lib/app/modules/home/models/voice_showcase_item.dart) defines each player configuration.
