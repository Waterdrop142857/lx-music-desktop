# Music SDK for Flutter

A comprehensive music SDK for Flutter that integrates with multiple Chinese music platforms including Kuwo, Kugou, Tencent, NetEase, Migu, and Baidu music APIs.

## Features

- Support for multiple music platforms (Kuwo, Kugou, Tencent, NetEase, Migu, Baidu)
- Unified API interface for all platforms
- Music search, playback, lyrics, and metadata retrieval
- Cross-platform compatibility (iOS, Android, Web, Desktop)

## Installation

Add this to your package's pubspec.yaml file:

```yaml
dependencies:
  music_sdk: ^1.0.0
```

## Usage

```dart
import 'package:music_sdk/music_sdk.dart';

// Initialize the music SDK
final musicSdk = MusicSdk();
await musicSdk.init();

// Search for music
final results = await musicSdk.searchMusic(name: 'Some Song', singer: 'Some Artist');

// Find specific music
final musicItems = await musicSdk.findMusic(name: 'Some Song', singer: 'Some Artist');
```

## Supported Platforms

- 酷我音乐 (Kuwo Music) - `kw`
- 酷狗音乐 (Kugou Music) - `kg` 
- QQ音乐 (Tencent Music) - `tx`
- 网易音乐 (NetEase Music) - `wy`
- 咪咕音乐 (Migu Music) - `mg`
- 千千音乐 (Baidu Music) - `bd`
- 虾米音乐 (Xiami Music) - `xm` (currently disabled)

## API Methods

The SDK provides unified methods across all platforms:

- `init()` - Initialize the SDK
- `searchMusic()` - Search for music tracks
- `findMusic()` - Find specific music by metadata
- Platform-specific methods for advanced features

## Contributing

Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.

## License

MIT