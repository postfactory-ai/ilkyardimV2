// emergency_screen.dart - SON DÜZELTMELER
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import 'package:contacts_service/contacts_service.dart'; // Kişi rehberi için

class EmergencyScreen extends StatefulWidget {
  const EmergencyScreen({super.key});

  @override
  State<EmergencyScreen> createState() => _EmergencyScreenState();
}

class _EmergencyScreenState extends State<EmergencyScreen> {
  List<EmergencyContact> _contacts = []; // İLK AÇILIŞTA BOŞ
  
  bool _showContacts = false; // Kişi listesini göster/gizle

  Future<void> _call112(BuildContext context) async {
    final uri = Uri.parse('tel:112');
    final ok = await launchUrl(uri);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Arama başlatılamadı.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _callContact(String phone) async {
    final uri = Uri.parse('tel:$phone');
    await launchUrl(uri);
  }

  Future<void> _shareLocation(BuildContext context) async {
    try {
      await Share.share(
        'ACİL DURUM! Konumum: (GPS koordinatları) - Lütfen 112\'yi ara ve bu konuma ambulans gönder!',
        subject: 'ACİL DURUM - Konum Paylaşımı',
      );
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Konum paylaşımı başlatılamadı.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // KİŞİ REHBERİNDEN SEÇME
  Future<void> _addContactFromAddressBook() async {
    try {
      final Contact? contact = await ContactsService.openDeviceContactPicker();
      
      if (contact != null && contact.phones!.isNotEmpty) {
        setState(() {
          _contacts.add(EmergencyContact(
            name: contact.displayName ?? 'İsimsiz',
            phone: contact.phones!.first.value ?? '',
          ));
        });
        
        // Başarılı ekleme mesajı
        ScaffoldMessenger.of(widget.key!.currentContext!).showSnackBar(
          SnackBar(
            content: Text('${contact.displayName} eklendi'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(widget.key!.currentContext!).showSnackBar(
        const SnackBar(
          content: Text('Kişi seçilemedi. İzin vermeniz gerekebilir.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // MANUEL KİŞİ EKLEME
  void _addManualContact() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Kişi Ekle'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'İsim',
                hintText: 'Örnek: Dr. Ahmet Yılmaz',
              ),
              onChanged: (value) {
                // İsim kaydet
              },
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Telefon',
                hintText: 'Örnek: 0555 123 4567',
              ),
              keyboardType: TextInputType.phone,
              onChanged: (value) {
                // Telefon kaydet
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('İptal'),
          ),
          ElevatedButton(
            onPressed: () {
              // Demo kişi ekle
              setState(() {
                _contacts.add(EmergencyContact(
                  name: 'Manuel Kişi ${_contacts.length + 1}',
                  phone: '05XX XXX XXXX',
                ));
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Kişi eklendi'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Ekle'),
          ),
        ],
      ),
    );
  }

  void _showEmergencyGuide(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.85,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (context, scrollController) {
          return Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Column(
              children: [
                // BAŞLIK
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD32F2F),
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.emergency, color: Colors.white, size: 28),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'ACİL DURUM REHBERİ',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
                
                // İÇERİK
                Expanded(
                  child: Container(
                    color: Colors.grey[50],
                    child: ListView(
                      controller: scrollController,
                      padding: const EdgeInsets.all(16),
                      children: const [
                        _EmergencyStep(
                          number: 1,
                          title: 'SAKİN OL',
                          description: 'Derin nefes al, panik yapma. Sakin kalmak doğru karar vermeni sağlar.',
                        ),
                        _EmergencyStep(
                          number: 2,
                          title: 'GÜVENLİĞİ SAĞLA',
                          description: 'Ortamda elektrik, gaz, trafik gibi tehlikeler var mı kontrol et. Önce kendi güvenliğini sağla.',
                        ),
                        _EmergencyStep(
                          number: 3,
                          title: '112\'Yİ ARA',
                          description: 'Hemen 112\'yi ara. Sakin bir şekilde: 1) Kesin yer ve adres, 2) Olayın tanımı, 3) Yaralı sayısı ve durumu, 4) Kendi iletişim bilgilerini ver.',
                        ),
                        _EmergencyStep(
                          number: 4,
                          title: 'HASTAYI DEĞERLENDİR',
                          description: 'ABC kontrolü yap: A) Hava yolu açık mı? B) Solunum var mı? C) Nabız var mı?',
                        ),
                        _EmergencyStep(
                          number: 5,
                          title: 'HAYATİ MÜDAHALE',
                          description: 'Kanama varsa baskı uygula, solunum yoksa CPR\'a başla, bilinç kapalıysa yan yatır.',
                        ),
                        _EmergencyStep(
                          number: 6,
                          title: 'YARDIM GELENE KADAR',
                          description: 'Hastayı izle, durumu kötüleşirse müdahaleyi güncelle, 112 ekibini karşıla.',
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const emergencyRed = Color(0xFFD32F2F);
    const cardRed = Color(0xFFC62828);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ACİL DURUM',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            letterSpacing: 0.5,
            fontSize: 18,
          ),
        ),
        backgroundColor: emergencyRed,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      body: Container(
        color: Colors.grey[50],
        child: ListView(
          children: [
            // BÜYÜK 112 BUTONU
            Container(
              margin: const EdgeInsets.all(20),
              height: 140,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFD32F2F), Color(0xFFB71C1C)],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: emergencyRed.withOpacity(0.4),
                    blurRadius: 15,
                    spreadRadius: 2,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => _call112(context),
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.emergency,
                          color: Colors.white,
                          size: 50,
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          '112',
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'TEK DOKUNUŞLA ARA',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white.withOpacity(0.95),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // KIRMIZI KARTLAR
            _buildRedActionCard(
              icon: Icons.menu_book,
              title: 'Acil Durum Rehberi',
              subtitle: 'Adım adım ne yapmalısın?',
              onTap: () => _showEmergencyGuide(context),
            ),

            _buildRedActionCard(
              icon: Icons.location_on,
              title: 'Konum Paylaş',
              subtitle: 'Yakınlarına konumunu gönder',
              onTap: () => _shareLocation(context),
            ),

            // ACİL İLETİŞİM KARTI
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Card(
                color: cardRed,
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    // KART BAŞLIĞI
                    InkWell(
                      onTap: () {
                        setState(() {
                          _showContacts = !_showContacts;
                        });
                      },
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.white.withOpacity(0.4), width: 2),
                              ),
                              child: const Icon(Icons.contacts, color: Colors.white, size: 28),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Acil İletişim',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    _contacts.isEmpty 
                                      ? 'Kişi eklemek için + butonuna tıkla' 
                                      : '${_contacts.length} kişi - Listelemek için dokun',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.white.withOpacity(0.9),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // EKLE BUTONU
                            PopupMenuButton<String>(
                              icon: const Icon(Icons.add, color: Colors.white),
                              itemBuilder: (context) => [
                                const PopupMenuItem(
                                  value: 'address_book',
                                  child: Row(
                                    children: [
                                      Icon(Icons.contacts, size: 20),
                                      SizedBox(width: 8),
                                      Text('Rehberden Seç'),
                                    ],
                                  ),
                                ),
                                const PopupMenuItem(
                                  value: 'manual',
                                  child: Row(
                                    children: [
                                      Icon(Icons.person_add, size: 20),
                                      SizedBox(width: 8),
                                      Text('Manuel Ekle'),
                                    ],
                                  ),
                                ),
                              ],
                              onSelected: (value) {
                                if (value == 'address_book') {
                                  _addContactFromAddressBook();
                                } else if (value == 'manual') {
                                  _addManualContact();
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    // KİŞİ LİSTESİ (GÖSTER/GİZLE)
                    if (_showContacts && _contacts.isNotEmpty)
                      ..._contacts.asMap().entries.map((entry) {
                        final index = entry.key;
                        final contact = entry.value;
                        return Container(
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(color: Colors.white.withOpacity(0.1)),
                              bottom: index == _contacts.length - 1 
                                ? BorderSide(color: Colors.white.withOpacity(0.1)) 
                                : BorderSide.none,
                            ),
                          ),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.white.withOpacity(0.2),
                              child: Text(
                                contact.name.isNotEmpty ? contact.name[0] : '?',
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                            title: Text(
                              contact.name,
                              style: const TextStyle(color: Colors.white),
                            ),
                            subtitle: Text(
                              contact.phone,
                              style: TextStyle(color: Colors.white.withOpacity(0.8)),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.phone, color: Colors.white, size: 20),
                                  onPressed: () => _callContact(contact.phone),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.white70, size: 20),
                                  onPressed: () {
                                    setState(() {
                                      _contacts.removeAt(index);
                                    });
                                  },
                                ),
                              ],
                            ),
                            tileColor: Colors.transparent,
                          ),
                        );
                      }).toList(),
                    
                    // BOŞ LİSTE MESAJI
                    if (_showContacts && _contacts.isEmpty)
                      Container(
                        padding: const EdgeInsets.all(20),
                        child: const Column(
                          children: [
                            Icon(Icons.people_alt, color: Colors.white70, size: 40),
                            SizedBox(height: 10),
                            Text(
                              'Henüz kişi eklenmemiş',
                              style: TextStyle(color: Colors.white70),
                            ),
                            SizedBox(height: 5),
                            Text(
                              '+ butonundan kişi ekleyin',
                              style: TextStyle(color: Colors.white54, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // HIZLI İLK YARDIM (KIRMIZI KART)
            _buildRedActionCard(
              icon: Icons.medical_services,
              title: 'Hızlı İlk Yardım',
              subtitle: 'En kritik 5 adım',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const _QuickFirstAidScreen(),
                  ),
                );
              },
            ),

            // UYARI MESAJI
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.orange[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange[200]!),
              ),
              child: Row(
                children: [
                  Icon(Icons.warning_amber, color: Colors.orange[700]),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'ÖNEMLİ UYARI',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.orange[800],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Bu uygulama ilk yardım eğitimi yerine geçmez. Acil durumlarda her zaman 112\'yi arayın.',
                          style: TextStyle(
                            color: Colors.orange[700],
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRedActionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    const cardRed = Color(0xFFC62828);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Card(
        color: cardRed,
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white.withOpacity(0.4), width: 2),
                  ),
                  child: Icon(icon, color: Colors.white, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ACİL ADIM BİLEŞENİ
class _EmergencyStep extends StatelessWidget {
  final int number;
  final String title;
  final String description;

  const _EmergencyStep({
    required this.number,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFFD32F2F),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Center(
              child: Text(
                '$number',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }
  }
}

// ACİL İLETİŞİM MODELİ
class EmergencyContact {
  final String name;
  final String phone;

  EmergencyContact({required this.name, required this.phone});
}

// HIZLI İLK YARDIM EKRANI (KIRMIZI KARTLAR)
class _QuickFirstAidScreen extends StatelessWidget {
  const _QuickFirstAidScreen();

  @override
  Widget build(BuildContext context) {
    const cardRed = Color(0xFFC62828);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hızlı İlk Yardım'),
        backgroundColor: const Color(0xFFD32F2F),
        foregroundColor: Colors.white,
      ),
      body: Container(
        color: Colors.grey[50],
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _RedFirstAidTip(
              icon: Icons.favorite,
              title: 'CPR (Kalp Masajı)',
              steps: [
                'Bilinci kontrol et',
                '112\'yi ara veya arat',
                '30 göğüs basısı (5-6 cm derinlik)',
                '2 suni solunum',
                '112 gelene kadar devam et',
              ],
            ),
            _RedFirstAidTip(
              icon: Icons.air,
              title: 'Tıkanıklık (Heimlich)',
              steps: [
                'Tam tıkanıklık: konuşamaz, öksüremez',
                '5 kez sırtına vur',
                '5 kez karına baskı (Heimlich)',
                'Bilinç kapanırsa CPR\'a başla',
              ],
            ),
            _RedFirstAidTip(
              icon: Icons.bloodtype,
              title: 'Şiddetli Kanama',
              steps: [
                'Temiz bezle direkt baskı uygula',
                'Kanama durmazsa ikinci bez ekle',
                'Bölgeyi kalp seviyesinden yukarı kaldır',
                'Turnike SADECE son çare',
              ],
            ),
            _RedFirstAidTip(
              icon: Icons.healing,
              title: 'Yanık',
              steps: [
                '15-20 dakika soğuk su tut',
                'Yanık giysileri keserek çıkar',
                'Su toplamış yerleri patlatma',
                'Yoğurt, diş macunu sürme',
              ],
            ),
            _RedFirstAidTip(
              icon: Icons.sick,
              title: 'Bilinç Kaybı',
              steps: [
                'ABC kontrolü yap',
                'Yan yatış pozisyonu ver',
                'Nefes alıyorsa 112\'yi ara',
                'Nefes almıyorsa CPR başlat',
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// KIRMIZI KART ŞEKLİNDE İLK YARDIM İPUCU
class _RedFirstAidTip extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<String> steps;

  const _RedFirstAidTip({
    required this.icon,
    required this.title,
    required this.steps,
  });

  @override
  Widget build(BuildContext context) {
    const cardRed = Color(0xFFC62828);
    
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      color: cardRed,
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // BAŞLIK
            Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
                  ),
                  child: Icon(icon, color: Colors.white, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // ADIMLAR
            ...steps.asMap().entries.map((entry) {
              final index = entry.key;
              final step = entry.value;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Center(
                        child: Text(
                          '${index + 1}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: cardRed,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        step,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}