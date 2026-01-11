import 'package:flutter/material.dart';
import '../services/local_store.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _store = LocalStore.instance;

  bool _notify = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final v = await _store.getBool('notify');
    if (!mounted) return;
    setState(() => _notify = v ?? true);
  }

  Future<void> _saveNotify(bool v) async {
    setState(() => _notify = v);
    await _store.setBool('notify', v);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
        children: [
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: cs.primary.withOpacity(0.10),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    alignment: Alignment.center,
                    child: Icon(Icons.person, color: cs.primary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Kullanıcı',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                SwitchListTile(
                  value: _notify,
                  onChanged: _saveNotify,
                  title: const Text('Bildirimler'),
                  subtitle: const Text('Öneriler ve hatırlatmalar'),
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Favoriler'),
                  subtitle: const Text('Bu build’de RAM içinde tutulur'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () async {
                    final favs = await _store.getFavorites();
                    if (!context.mounted) return;
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('Favoriler'),
                        content: Text(favs.isEmpty ? 'Henüz favori yok.' : favs.join(', ')),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Kapat')),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          Card(
            margin: EdgeInsets.zero,
            child: ListTile(
              title: const Text('Sıfırla'),
              subtitle: const Text('Geçici verileri temizle'),
              trailing: const Icon(Icons.delete_outline),
              onTap: () async {
                await _store.clear();
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Geçici veriler temizlendi.')),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
