/// LocalStore (MVP / Build unblocker)
/// ----------------------------------
/// Bu sürüm shared_preferences kullanmaz.
/// Veriler uygulama çalıştığı süre boyunca RAM'de tutulur (kalıcı değil).
///
/// Daha sonra istersen tekrar "kalıcı depolama" için
/// shared_preferences ya da hive gibi bir çözüm ekleriz.

class LocalStore {
  LocalStore._();
  static final LocalStore instance = LocalStore._();

  static final Map<String, Object?> _mem = <String, Object?>{};

  Future<void> setString(String key, String value) async {
    _mem[key] = value;
  }

  Future<String?> getString(String key) async {
    final v = _mem[key];
    return v is String ? v : null;
  }

  Future<void> setBool(String key, bool value) async {
    _mem[key] = value;
  }

  Future<bool?> getBool(String key) async {
    final v = _mem[key];
    return v is bool ? v : null;
  }

  Future<void> setInt(String key, int value) async {
    _mem[key] = value;
  }

  Future<int?> getInt(String key) async {
    final v = _mem[key];
    return v is int ? v : null;
  }

  Future<void> setStringList(String key, List<String> value) async {
    _mem[key] = List<String>.from(value);
  }

  Future<List<String>?> getStringList(String key) async {
    final v = _mem[key];
    return v is List<String> ? List<String>.from(v) : null;
  }

  Future<void> remove(String key) async {
    _mem.remove(key);
  }

  Future<void> clear() async {
    _mem.clear();
  }

  // Uygulamada sık kullanılan hazır anahtarlar (istersen değiştirebilirsin)
  static const String kFavorites = 'favorites';
  static const String kRecents = 'recents';

  Future<List<String>> getFavorites() async {
    return (await getStringList(kFavorites)) ?? <String>[];
  }

  Future<void> setFavorites(List<String> ids) async {
    await setStringList(kFavorites, ids);
  }

  Future<List<String>> getRecents() async {
    return (await getStringList(kRecents)) ?? <String>[];
  }

  Future<void> setRecents(List<String> ids) async {
    await setStringList(kRecents, ids);
  }

  Future<bool> toggleFavorite(String id) async {
    final favs = await getFavorites();
    final exists = favs.contains(id);
    if (exists) {
      favs.remove(id);
    } else {
      favs.insert(0, id);
    }
    await setFavorites(favs);
    return !exists;
  }

  Future<void> pushRecent(String id, {int limit = 20}) async {
    final rec = await getRecents();
    rec.remove(id);
    rec.insert(0, id);
    if (rec.length > limit) {
      rec.removeRange(limit, rec.length);
    }
    await setRecents(rec);
  }
}
