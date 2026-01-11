// screens/should_do_screen.dart
import 'package:flutter/material.dart';
import '../models/topic.dart';

class ShouldDoScreen extends StatelessWidget {
  final Topic topic;

  const ShouldDoScreen({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${topic.title} - Yapılır/Yapılmaz'),
        backgroundColor: topic.color,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // BAŞLIK BÖLÜMÜ
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: topic.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: topic.color.withOpacity(0.3), width: 2),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: topic.color.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: topic.color, width: 2),
                      ),
                      child: Center(
                        child: Icon(
                          topic.icon,
                          color: topic.color,
                          size: 32,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            topic.title,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: topic.color,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            topic.subtitle,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // YAPILACAKLAR BÖLÜMÜ (YEŞİL)
              _buildSection(
                title: 'YAPILACAKLAR',
                icon: Icons.check_circle,
                color: Colors.green,
                items: _getShouldDoList(topic),
              ),

              const SizedBox(height: 25),

              // YAPILMAYACAKLAR BÖLÜMÜ (KIRMIZI)
              _buildSection(
                title: 'YAPILMAYACAKLAR',
                icon: Icons.cancel,
                color: Colors.red,
                items: _getShouldNotDoList(topic),
              ),

              const SizedBox(height: 30),

              // ACİL UYARI
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.orange[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.orange[300]!),
                ),
                child: Row(
                  children: [
                    Icon(Icons.emergency, color: Colors.orange[700]),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'ACİL DURUM',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange[800],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Bu bilgiler ilk yardım eğitimi yerine geçmez. Acil durumlarda hemen 112\'yi arayınız.',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.orange[700],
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
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required Color color,
    required List<String> items,
  }) {
    return Card(
      color: color.withOpacity(0.05),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: color.withOpacity(0.3), width: 2),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // BAŞLIK
            Row(
              children: [
                Icon(icon, color: color, size: 28),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // MADDE LİSTESİ
            Column(
              children: items.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // SIRA NUMARASI
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Center(
                          child: Text(
                            '${index + 1}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      
                      // MADDE İÇERİĞİ
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: color.withOpacity(0.2)),
                          ),
                          child: Text(
                            item,
                            style: const TextStyle(
                              fontSize: 15,
                              color: Colors.black87,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  // TÜM 14 KONU İÇİN YAPILACAKLAR LİSTESİ
  List<String> _getShouldDoList(Topic topic) {
    switch (topic.id) {
      // 1. GENEL İLK YARDIM
      case 'genel-01':
        return [
          '112\'yi hemen ara',
          'Kendi güvenliğini sağla',
          'Hastanın bilincini kontrol et',
          'ABC kontrolü yap (Hava yolu, Solunum, Dolaşım)',
          'Kanama kontrolü yap',
          'Hastayı sakinleştir',
          'Çevredeki riskleri uzaklaştır',
        ];

      // 2. HASTA/OLAY YERİ DEĞERLENDİRMESİ
      case 'degerlendirme-01':
        return [
          'Ortam güvenli mi kontrol et',
          'Elektrik, gaz, trafik tehlikesi var mı bak',
          'Hastanın yanıt verip vermediğini kontrol et',
          '112\'yi ara',
          'ABC kontrolü yap',
          'İkinci değerlendirme yap (baştan aşağı)',
          'Yaşam bulgularını kontrol et',
        ];

      // 3. TEMEL YAŞAM DESTEĞİ
      case 'tyd-01':
        return [
          'Bilinci kontrol et',
          '112\'yi ara veya arat',
          'Sert zemine sırtüstü yatır',
          'Göğüs kemiğinin alt yarısına ellerini yerleştir',
          '30 göğüs basısı yap (5-6 cm derinlik)',
          '2 suni solunum yap',
          '112 veya OED gelene kadar devam et',
        ];

      // 4. SOLUNUM YOLU TIKANIKLIĞI
      case 'tikaniklik-01':
        return [
          'Kısmi tıkanıklıkta öksürmeye teşvik et',
          'Tam tıkanıklıkta 5 kez sırtına vur',
          '5 kez karına baskı uygula (Heimlich)',
          'Bilinç kapanırsa TYD\'ye başla',
          'Bebeklerde sırt vuruşu + göğüs basısı',
          '112\'yi ara',
          'Cismi görebiliyorsan çıkar',
        ];

      // 5. KANAMALAR
      case 'kanama-01':
        return [
          'Kanayan yer üzerine temiz bezle direkt basınç uygula',
          'Kanama durmazsa ikinci bir bez ekle',
          'Kanayan bölgeyi kalp seviyesinden yukarı kaldır',
          'Turnike sadece son çare olarak uygula',
          'İç kanama şüphesinde şok pozisyonu ver',
          'Yaradaki yabancı cismi çıkarmaya çalışma',
          '112\'yi ara',
        ];

      // 6. YARALANMALAR
      case 'yaralanma-01':
        return [
          'Yaşam bulgularını değerlendir (ABC)',
          'Kanamayı durdur',
          'Yaranın üzerini temiz bezle kapat',
          'Batık cismi sabitle, çıkarmaya çalışma',
          'Açık kırık varsa steril ört',
          'Sağlık kuruluşuna gitmesini sağla',
          'Tetanos aşısı konusunda uyar',
        ];

      // 7. YANIK, SICAK ÇARPMASI VE DONMA
      case 'yanik-01':
        return [
          'Yanık bölgeyi 15-20 dakika soğuk suda tut',
          'Yanık giysileri keserek çıkar',
          'Kimyasal yanıkta bol suyla yıka',
          'Sıcak çarpmasında serin yere al',
          'Donmada ılık ortama al, ovma',
          'Su toplamış yerleri patlatma',
          '112\'yi ara',
        ];

      // 8. KIRIK, ÇIKIK VE BURKULMALAR
      case 'kirik-01':
        return [
          'Hareket ettirme',
          'Açık kırıkta yarayı temiz bezle kapat',
          'Kırık bölgeyi alt ve üst eklemleri de içine alacak şekilde tespit et',
          'Çıkığı yerine oturtmaya çalışma',
          'Soğuk uygula',
          'Kol kırığında yüzük, saat gibi eşyaları çıkar',
          '112\'yi ara',
        ];

      // 9. BİLİNÇ BOZUKLUKLARI
      case 'bilinc-01':
        return [
          '112\'yi hemen ara',
          'ABC kontrolü yap',
          'Yan yatış (koma) pozisyonu ver',
          'Şok pozisyonu ver (ayaklar yukarı)',
          'Sara nöbetinde başını koru',
          'Kan şekeri düşüklüğünde şeker ver (bilinç açıksa)',
          'Üstünü ört, vücut ısısını koru',
        ];

      // 10. ZEHİRLENMELER
      case 'zehir-01':
        return [
          '114 Zehir Danışma\'yı ara',
          'Zehir kutusunu/şişesini sakla',
          'Solunum ve bilinç kontrolü yap',
          'Kimyasal zehirlenmede giysileri çıkar',
          'Cilt temasında bol suyla yıka',
          'Solunum yolu zehirlenmesinde temiz havaya çıkar',
          '112\'yi ara',
        ];

      // 11. HAYVAN ISIRMALARI
      case 'hayvan-01':
        return [
          'Yarayı bol sabunlu suyla 10-15 dakika yıka',
          'Temiz bezle kapat',
          'Mutlaka hastaneye git (tetanoz+kuduz aşısı)',
          'Hayvanı gözlem altına aldırmaya çalış',
          'Yılan sokmasında sakin ol, hareketi azalt',
          'Arı sokmasında iğneyi cımbızla çıkar (sıkma)',
          '112\'yi ara (şiddetli alerji varsa)',
        ];

      // 12. YABANCI CİSİM KAÇMASI
      case 'yabanci-01':
        return [
          'Göze cisim kaçtıysa ovuşturmamasını söyle',
          'Görünür cisim varsa temiz bez ucuyla al',
          'Kulağa cisim kaçtıysa cımbızla çıkar (görünüyorsa)',
          'Buruna cisim kaçtıysa sümkürt',
          'Çıkmıyorsa doktora git',
          'Deriye batık cismi steril iğneyle çıkar (küçükse)',
          '112\'yi ara (zor durumdaysa)',
        ];

      // 13. BOĞULMALAR
      case 'bogulma-01':
        return [
          'Güvenliği sağla (kendini riske atma)',
          'Sudan çıkar, ıslak giysileri çıkar',
          'ABC kontrolü yap',
          'Solunum yoksa TYD\'ye başla',
          'Tam tıkanıklıkta Heimlich yap',
          '112\'yi ara',
          'Battaniye ile ısıt',
        ];

      // 14. TAŞIMA TEKNİKLERİ
      case 'tasima-01':
        return [
          'Hayati tehlike yoksa hareket ettirme',
          'Omurga yaralanması şüphesinde asla hareket ettirme',
          'Sadece yangın, patlama tehlikesi varsa taşı',
          'Birden fazla kişiyle taşı',
          'Vücut düz eksende olsun',
          'Kırık varsa sabitledikten sonra taşı',
          'Doğru pozisyonda taşı (yan yatış, şok pozisyonu)',
        ];

      default:
        return [
          '112\'yi ara',
          'Güvenliği sağla',
          'Hastayı değerlendir',
          'Doğru pozisyon ver',
          '112 gelene kadar izle',
          'Sakin ol',
          'Doğru bilgi ver',
        ];
    }
  }

  // TÜM 14 KONU İÇİN YAPILMAYACAKLAR LİSTESİ
  List<String> _getShouldNotDoList(Topic topic) {
    switch (topic.id) {
      // 1. GENEL İLK YARDIM
      case 'genel-01':
        return [
          'Tıbbi eğitimin yoksa müdahale etme',
          'Hastayı gereksiz hareket ettirme',
          'İlaç verme',
          'Bilinci kapalıya ağızdan sıvı verme',
          'Hastanın üzerine kalabalık toplama',
          'Yanlış bilgi verme',
          'Panik yapma',
        ];

      // 2. HASTA/OLAY YERİ DEĞERLENDİRMESİ
      case 'degerlendirme-01':
        return [
          'Tehlike altında müdahale etme',
          'Gereksiz yere hastayı hareket ettirme',
          'Olay yerinden delilleri karıştırma',
          'Hastayı yalnız bırakma',
          'Aceleci davranma',
          'Yanlış değerlendirme yapma',
          'Zaman kaybetme',
        ];

      // 3. TEMEL YAŞAM DESTEĞİ
      case 'tyd-01':
        return [
          'Nabız kontrolü için zaman kaybetme',
          'Yanlış pozisyonda bası yapma',
          'Solunum kontrolü için 10 saniyeden fazla beklememe',
          'Bilinci açık kişiye CPR yapma',
          'TYD\'yi erken bırakma',
          'Yanlış sayıda bası/solunum yapma',
          'Aşırı güç uygulama',
        ];

      // 4. SOLUNUM YOLU TIKANIKLIĞI
      case 'tikaniklik-01':
        return [
          'Öksürebilen kişiye müdahale etme',
          'Parmakla körlemesine cisim çıkarmaya çalışma',
          'Su veya yiyecek verme',
          'Bebekleri baş aşağı sallama',
          'Sırta gereğinden fazla güçle vurma',
          'Heimlich\'i yanlış yerde uygulama',
          'Zaman kaybetme',
        ];

      // 5. KANAMALAR
      case 'kanama-01':
        return [
          'Yaranın içine antiseptik dökme',
          'Turnikeyi 2 saatten fazla tutma',
          'Batmış cismi çıkarmaya çalışma',
          'Kirli bez kullanma',
          'Kanamayı hafife alma',
          'Turnikeyi ilk seçenek olarak kullanma',
          'İç kanamayı göz ardı etme',
        ];

      // 6. YARALANMALAR
      case 'yaralanma-01':
        return [
          'Yaranın içini yıkama',
          'Batık cismi çıkarmaya çalışma',
          'Pamuk kullanma',
          'Yaraya tütün, tuz basma',
          'Delici göğüs yaralanmasında yarayı tam kapatma',
          'Organları içeri sokmaya çalışma',
          'Omurga yaralanmasında hareket ettirme',
        ];

      // 7. YANIK, SICAK ÇARPMASI VE DONMA
      case 'yanik-01':
        return [
          'Yoğurt, diş macunu, salça sürme',
          'Buz direkt temas ettirme',
          'Yanık üzerine baskı uygulama',
          'Su toplamış yerleri patlatma',
          'Donmuş bölgeyi ovma',
          'Sıcak çarpmasında alkol verme',
          'Kimyasal yanıkta nötralize etmeye çalışma',
        ];

      // 8. KIRIK, ÇIKIK VE BURKULMALAR
      case 'kirik-01':
        return [
          'Kırığı yerine oturtmaya çalışma',
          'Sıkı sargı yapma',
          'Isı uygulama',
          'Ağrı kesici verme (bilinç kapalıysa)',
          'Çıkığı zorla düzeltmeye çalışma',
          'Burkulmada masaj yapma',
          'Yanlış tespit malzemesi kullanma',
        ];

      // 9. BİLİNÇ BOZUKLUKLARI
      case 'bilinc-01':
        return [
          'Ağızdan bir şey verme',
          'Kasılmaları zorla durdurmaya çalışma',
          'Soğan, kolonya koklatma',
          'Bayılan kişiyi hemen ayağa kaldırma',
          'Şoktaki hastaya su verme',
          'Nöbet geçireni tutmaya çalışma',
          'Göz bebeklerine ışık tutma',
        ];

      // 10. ZEHİRLENMELER
      case 'zehir-01':
        return [
          'Kusturmaya çalışma (özellikle yakıcı maddelerde)',
          'Bilinçsiz hastaya ağızdan bir şey verme',
          'Süt içirme',
          'Zehiri nötralize etmeye çalışma',
          'Kendini korumadan müdahale etme',
          'Zehirli maddeyi atmak',
          'Zaman kaybetme',
        ];

      // 11. HAYVAN ISIRMALARI
      case 'hayvan-01':
        return [
          'Yarayı emme',
          'Turnike uygulama',
          'Yarayı dikmeye çalışma',
          'Yılan sokmasında kesme/emme işlemi yapma',
          'Arı iğnesini sıkarak çıkarma',
          'Kuduz şüphesini hafife alma',
          'Hayvanı öldürme',
        ];

      // 12. YABANCI CİSİM KAÇMASI
      case 'yabanci-01':
        return [
          'Göze bastırma',
          'Cisim batmışsa çıkarmaya çalışma',
          'Gözü ovuşturma',
          'Kulağa su veya yağ damlatma',
          'Burundaki cismi içeri itmeye çalışma',
          'Cımbızla görünmeyen cismi çıkarmaya çalışma',
          'Zorlama',
        ];

      // 13. BOĞULMALAR
      case 'bogulma-01':
        return [
          'Su çıkarmaya çalışma (Heimlich vs.)',
          'Zaman kaybetme',
          'Vücut ısısını düşürme',
          'Solunum yolunu kontrol etmeden solunum verme',
          'Kendini riske atma',
          'Soğuk suda bekleme',
          'Yanlış pozisyon verme',
        ];

      // 14. TAŞIMA TEKNİKLERİ
      case 'tasima-01':
        return [
          'Omurga yaralanması şüphesinde hareket ettirme',
          'Tek başına zorlama',
          'Hasta oturur pozisyonda taşıma',
          'Yanlış pozisyonda taşıma',
          'Aceleci davranma',
          'Desteksiz taşıma',
          'Hastayı sarsma',
        ];

      default:
        return [
          'Hastayı gereksiz hareket ettirme',
          'İlaç verme',
          'Bilinci kapalıya sıvı verme',
          'Panik yapma',
          'Yanlış bilgi verme',
          'Kendini riske atma',
          'Zaman kaybetme',
        ];
    }
  }
}