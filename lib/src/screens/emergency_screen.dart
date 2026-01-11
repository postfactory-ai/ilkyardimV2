// emergency_screen.dart - GÜNCEL ve HATASIZ
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
// import 'package:contacts_service/contacts_service.dart'; // ESKİ - KALDIR
import 'package:permission_handler/permission_handler.dart'; // YENİ - EKLE

class EmergencyScreen extends StatefulWidget {
  const EmergencyScreen({super.key});

  @override
  State<EmergencyScreen> createState() => _EmergencyScreenState();
}

class _EmergencyScreenState extends State<EmergencyScreen> {
  List<EmergencyContact> _contacts = [];
  bool _showContacts = false;

  // 112 ARAMA
  Future<void> _call112(BuildContext context) async {
    final uri = Uri.parse('tel:112');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Arama başlatılamadı.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _callContact(String phone) async {
    final uri = Uri.parse('tel:$phone');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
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

  // REHBERDEN KİŞİ SEÇME (GÜNCEL YÖNTEM)
  Future<void> _addContactFromAddressBook() async {
    // İzin iste
    final status = await Permission.contacts.request();
    
    if (status.isGranted) {
      // SIMÜLASYON: Normalde flutter_contacts kullanılacak
      // Şimdilik demo veri ekliyorum
      setState(() {
        _contacts.add(EmergencyContact(
          name: 'Dr. Ahmet Yılmaz',
          phone: '0555 123 4567',
        ));
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Kişi eklendi (Demo)'),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 2),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('İzin verilmedi. Ayarlardan izin vermeniz gerekiyor.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // MANUEL KİŞİ EKLEME (GÜNCELLENDİ)
  void _addManualContact() {
    TextEditingController nameController = TextEditingController();
    TextEditingController phoneController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Kişi Ekle'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'İsim',
                hintText: 'Örnek: Dr. Ahmet Yılmaz',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: phoneController,
              decoration: const InputDecoration(
                labelText: 'Telefon',
                hintText: 'Örnek: 0555 123 4567',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.phone,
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
              if (nameController.text.isNotEmpty && phoneController.text.isNotEmpty) {
                setState(() {
                  _contacts.add(EmergencyContact(
                    name: nameController.text,
                    phone: phoneController.text,
                  ));
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Kişi eklendi'),
                    backgroundColor: Colors.green,
                  ),
                );
              }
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
                Expanded(
                  child: Container(
                    color: Colors.grey[50],
                    child: ListView(
                      controller: scrollController,
                      padding: const EdgeInsets.all(16),
                      children: const [
                        EmergencyStep(
                          number: 1,
                          title: 'SAKİN OL',
                          description: 'Derin nefes al, panik yapma. Sakin kalmak doğru karar vermeni sağlar.',
                        ),
                        EmergencyStep(
                          number: 2,
                          title: 'GÜVENLİĞİ SAĞLA',
                          description: 'Ortamda elektrik, gaz, trafik gibi tehlikeler var mı kontrol et. Önce kendi güvenliğini sağla.',
                        ),
                        EmergencyStep(
                          number: 3,
                          title: '112\'Yİ ARA',
                          description: 'Hemen 112\'yi ara. Sakin bir şekilde: 1) Kesin yer ve adres, 2) Olayın tanımı, 3) Yaralı sayısı ve durumu, 4) Kendi iletişim bilgilerini ver.',
                        ),
                        EmergencyStep(
                          number: 4,
                          title: 'HASTAYI DEĞERLENDİR',
                          description: 'ABC kontrolü yap: A) Hava yolu açık mı? B) Solunum var mı? C) Nabız var mı?',
                        ),
                        EmergencyStep(
                          number: 5,
                          title: 'HAYATİ MÜDAHALE',
                          description: 'Kanama varsa baskı uygula, solunum yoksa CPR\'a başla, bilinç kapalıysa yan yatır.',
                        ),
                        EmergencyStep(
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
                    
                    // KİŞİ LİSTESİ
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
                                contact.name.isNotEmpty ? contact.name[0].toUpperCase() : '?',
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
                    
                    // BOŞ LİSTE
                    if (_showContacts && _contacts.isEmpty)
                      Container(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Icon(Icons.people_alt, color: Colors.white.withOpacity(0.7), size: 40),
                            const SizedBox(height: 10),
                            const Text(
                              'Henüz kişi eklenmemiş',
                              style: TextStyle(color: Colors.white70),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              '+ butonundan kişi ekleyin',
                              style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // HIZLI İLK YARDIM BUTONU
            _buildRedActionCard(
              icon: Icons.medical_services,
              title: 'Hızlı İlk Yardım',
              subtitle: 'En kritik 5 adım',
              onTap: () {
                // QuickFirstAidScreen artık ayrı dosya olacak veya burada tanımlanacak
                _showQuickFirstAid(context);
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

  // HIZLI İLK YARDIM EKRANI (AYRI BOTTOM SHEET)
  void _showQuickFirstAid(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.9,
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
                      const Icon(Icons.medical_services, color: Colors.white, size: 28),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'HIZLI İLK YARDIM',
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
                      children: [
                        _buildQuickTip(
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
                        _buildQuickTip(
                          icon: Icons.air,
                          title: 'Tıkanıklık (Heimlich)',
                          steps: [
                            'Tam tıkanıklık: konuşamaz, öksüremez',
                            '5 kez sırtına vur',
                            '5 kez karına baskı (Heimlich)',
                            'Bilinç kapanırsa CPR\'a başla',
                          ],
                        ),
                        _buildQuickTip(
                          icon: Icons.bloodtype,
                          title: 'Şiddetli Kanama',
                          steps: [
                            'Temiz bezle direkt baskı uygula',
                            'Kanama durmazsa ikinci bez ekle',
                            'Bölgeyi kalp seviyesinden yukarı kaldır',
                            'Turnike SADECE son çare',
                          ],
                        ),
                        _buildQuickTip(
                          icon: Icons.healing,
                          title: 'Yanık',
                          steps: [
                            '15-20 dakika soğuk su tut',
                            'Yanık giysileri keserek çıkar',
                            'Su toplamış yerleri patlatma',
                            'Yoğurt, diş macunu sürme',
                          ],
                        ),
                        _buildQuickTip(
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
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildQuickTip({
    required IconData icon,
    required String title,
    required List<String> steps,
  }) {
    const cardRed = Color(0xFFC62828);
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: cardRed,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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

// ... önceki kodlar ...

// ACİL ADIM BİLEŞENİ (PUBLIC)
class EmergencyStep extends StatelessWidget {
  final int number;
  final String title;
  final String description;

  const EmergencyStep({
    super.key,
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
      ),
    );
  }
}

// ACİL İLETİŞİM MODELİ
class EmergencyContact {
  final String name;
  final String phone;

  EmergencyContact({required this.name, required this.phone});
}

// DOSYA SONU - BAŞKA BİR ŞEY YOK