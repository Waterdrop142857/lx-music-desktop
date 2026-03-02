// Music SDK for Flutter
// Port of the JavaScript music SDK to Dart/Flutter

class MusicSdk {
  static final MusicSdk _instance = MusicSdk._internal();
  
  factory MusicSdk() {
    return _instance;
  }
  
  MusicSdk._internal();

  // Import platform-specific implementations
  late final KwMusicApi kw = KwMusicApi();
  late final KgMusicApi kg = KgMusicApi();
  late final TxMusicApi tx = TxMusicApi();
  late final WyMusicApi wy = WyMusicApi();
  late final MgMusicApi mg = MgMusicApi();
  late final BdMusicApi bd = BdMusicApi();
  late final XmMusicApi xm = XmMusicApi();

  final List<MusicSource> sources = [
    MusicSource(name: '酷我音乐', id: 'kw'),
    MusicSource(name: '酷狗音乐', id: 'kg'),
    MusicSource(name: 'QQ音乐', id: 'tx'),
    MusicSource(name: '网易音乐', id: 'wy'),
    MusicSource(name: '咪咕音乐', id: 'mg'),
    MusicSource(name: '虾米音乐', id: 'xm'),
    // MusicSource(name: '百度音乐', id: 'bd'), // Currently commented out in original
  ];

  Future<void> init() async {
    final tasks = <Future<void>>[];
    for (final source in sources) {
      final api = getApiById(source.id);
      if (api != null && api.hasInitMethod) {
        tasks.add(api.init());
      }
    }
    await Future.wait(tasks);
  }

  MusicApi? getApiById(String id) {
    switch (id) {
      case 'kw': return kw;
      case 'kg': return kg;
      case 'tx': return tx;
      case 'wy': return wy;
      case 'mg': return mg;
      case 'bd': return bd;
      case 'xm': return xm;
      default: return null;
    }
  }

  /// Search for music across all platforms except the specified source
  Future<List<MusicSearchResult>> searchMusic({
    required String name,
    String? singer,
    String? source,
    int limit = 25,
  }) async {
    final tasks = <Future<MusicSearchResult?>>[];

    for (final musicSource in sources) {
      // Skip excluded sources and the source we're searching from
      if (musicSource.id == 'xm' || musicSource.id == source) continue;

      final api = getApiById(musicSource.id);
      if (api?.hasSearchMethod == true) {
        tasks.add(
          api!.searchMusic('$name ${singer ?? ''}'.trim(), page: 1, limit: limit)
              .catchError((_) => null),
        );
      }
    }

    final results = await Future.wait(tasks);
    return results.where((result) => result != null).cast<MusicSearchResult>().toList();
  }

  /// Find music by matching criteria across platforms
  Future<List<MusicItem>> findMusic({
    required String name,
    String? singer,
    String? albumName,
    String? interval,
    String? source,
  }) async {
    final lists = await searchMusic(
      name: name,
      singer: singer,
      source: source,
      limit: 25,
    );

    // Implementation would continue here based on the original JS logic
    // For now, returning an empty list until individual platform APIs are implemented
    return [];
  }
}

class MusicSource {
  final String name;
  final String id;

  MusicSource({required this.name, required this.id});
}

abstract class MusicApi {
  bool get hasInitMethod => false;
  bool get hasSearchMethod => false;
  
  Future<void> init() async {}
  Future<MusicSearchResult?> searchMusic(String query, {int page = 1, int limit = 20}) async {
    return null;
  }
}

class KwMusicApi implements MusicApi {
  @override
  bool get hasInitMethod => false;
  
  @override
  bool get hasSearchMethod => true;
  
  @override
  Future<MusicSearchResult?> searchMusic(String query, {int page = 1, int limit = 20}) async {
    // Implementation would go here
    return null;
  }
}

class KgMusicApi implements MusicApi {
  @override
  bool get hasInitMethod => false;
  
  @override
  bool get hasSearchMethod => true;
  
  @override
  Future<MusicSearchResult?> searchMusic(String query, {int page = 1, int limit = 20}) async {
    // Implementation would go here
    return null;
  }
}

class TxMusicApi implements MusicApi {
  @override
  bool get hasInitMethod => false;
  
  @override
  bool get hasSearchMethod => true;
  
  @override
  Future<MusicSearchResult?> searchMusic(String query, {int page = 1, int limit = 20}) async {
    // Implementation would go here
    return null;
  }
}

class WyMusicApi implements MusicApi {
  @override
  bool get hasInitMethod => false;
  
  @override
  bool get hasSearchMethod => true;
  
  @override
  Future<MusicSearchResult?> searchMusic(String query, {int page = 1, int limit = 20}) async {
    // Implementation would go here
    return null;
  }
}

class MgMusicApi implements MusicApi {
  @override
  bool get hasInitMethod => false;
  
  @override
  bool get hasSearchMethod => true;
  
  @override
  Future<MusicSearchResult?> searchMusic(String query, {int page = 1, int limit = 20}) async {
    // Implementation would go here
    return null;
  }
}

class BdMusicApi implements MusicApi {
  @override
  bool get hasInitMethod => false;
  
  @override
  bool get hasSearchMethod => true;
  
  @override
  Future<MusicSearchResult?> searchMusic(String query, {int page = 1, int limit = 20}) async {
    // Implementation would go here
    return null;
  }
}

class XmMusicApi implements MusicApi {
  @override
  bool get hasInitMethod => false;
  
  @override
  bool get hasSearchMethod => false; // Excluded in original
  
  @override
  Future<MusicSearchResult?> searchMusic(String query, {int page = 1, int limit = 20}) async {
    return null;
  }
}

class MusicSearchResult {
  final String source;
  final List<MusicItem> list;

  MusicSearchResult({required this.source, required this.list});
}

class MusicItem {
  final String id;
  final String name;
  final String singer;
  final String albumName;
  final String interval;
  final String source;

  MusicItem({
    required this.id,
    required this.name,
    required this.singer,
    required this.albumName,
    required this.interval,
    required this.source,
  });
}