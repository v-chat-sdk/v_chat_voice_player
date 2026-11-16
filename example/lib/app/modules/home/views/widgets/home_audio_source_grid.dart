part of '../home_view.dart';

class _AudioSourceGrid extends StatelessWidget {
  const _AudioSourceGrid();

  @override
  Widget build(BuildContext context) {
    return const _ResponsiveWrap(
      minItemWidth: 260,
      children: [
        _AudioSourceCard(
          icon: Icons.cloud_download_outlined,
          title: 'Remote URL',
          description: 'Stream or cache an audio file from your API or CDN.',
          code: "VPlatformFile.fromUrl(\n  networkUrl: audioUrl,\n)",
        ),
        _AudioSourceCard(
          icon: Icons.folder_open_outlined,
          title: 'Local file',
          description: 'Play a recording or cached file already on the device.',
          code: "VPlatformFile.fromPath(\n  fileLocalPath: file.path,\n)",
        ),
        _AudioSourceCard(
          icon: Icons.memory_rounded,
          title: 'In-memory bytes',
          description:
              'Create a source directly from bytes. Seeking is not available.',
          code: "VPlatformFile.fromBytes(\n  bytes: audioBytes,\n  name: 'audio.mp3',\n)",
        ),
      ],
    );
  }
}
