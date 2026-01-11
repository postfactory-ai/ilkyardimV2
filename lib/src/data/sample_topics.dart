import 'package:flutter/material.dart';
import '../models/topic.dart';

const Color emergencyRed = Color(0xFFD32F2F);
const Color warningOrange = Color(0xFFFF9800);
const Color infoBlue = Color(0xFF2196F3);

final List<Topic> sampleTopics = [
  // 1. GENEL İLK YARDIM BİLGİLERİ
  Topic(
    id: 'genel-01',
    category: 'Temel Bilgiler',
    title: 'Genel İlk Yardım Bilgileri',
    summary: 'İlk yardımın temel tanımları, amaçları, uygulamaları ve ilk yardımcının özellikleri.',
    risk: 'Bilgi',
    minutes: 10,
    icon: Icons.medical_services,
    color: infoBlue,
    riskLevel: 'Temel Bilgi',
    subtitle: 'Doğru müdahale hayat kurtarır!',
    contentBlocks: const [
      WikiContentBlock(
        title: 'İlk Yardım Nedir?',
        bulletPoints: [
          'Herhangi bir kaza veya yaşamı tehlikeye düşüren bir durumda, sağlık görevlilerinin yardımı sağlanıncaya kadar, hayatın kurtarılması ya da durumun kötüye gitmesini önlemek amacıyla olay yerinde, tıbbi araç ve gereç aranmaksızın mevcut araç ve gereçlerle yapılan ilaçsız uygulamalardır.',
          'Acil tedavi ise, hasta ve yaralılara doktor ve sağlık personeli tarafından yapılan tıbbi müdahalelerdir.',
        ],
      ),
      WikiContentBlock(
        title: 'İlk Yardımın Temel Uygulamaları',
        bulletPoints: [
          'Koruma: Olay yerinde oluşabilecek tehlikeleri belirleyerek güvenli bir çevre oluşturmak.',
          'Bildirme: En hızlı şekilde 112 Acil Çağrı Merkezini aramak veya aratmak.',
          'Kurtarma (Müdahale): Olay yerinde hasta/yaralılara hızlı ve sakin bir şekilde müdahale etmek.',
        ],
        tip: '112 aranırken sakin olunmalı, kesin yer ve adres, olayın tanımı, hasta/yaralı sayısı ve durumu, kendinizin kimlik bilgileri net bir şekilde verilmelidir.',
      ),
      WikiContentBlock(
        title: 'Hayat Kurtarma Zinciri',
        bulletPoints: [
          '1. Halka - 112 Acil Çağrı Merkezinin aranması.',
          '2. Halka - Olay yerinde temel yaşam desteği yapılması.',
          '3. Halka - Olay yerinde şok cihazı (OED) kullanılması.',
          '4. Halka - Ambulans ekiplerince canlandırma müdahalelerinin yapılması.',
          '5. Halka - Hastanede canlandırma sonrası tedavi ve bakım yapılması.',
          '6. Halka - İyileşme.',
        ],
        tip: 'İlk üç halka, ilk yardımcının görevidir.',
      ),
      WikiContentBlock(
        title: 'İlk Yardımın ABC\'si',
        bulletPoints: [
          'A. Hava yolu açıklığının değerlendirilmesi',
          'B. Solunumun değerlendirilmesi (Bak-Dinle-Hisset)',
          'C. Dolaşımın değerlendirilmesi (Şah damarından 5 saniye nabız kontrolü)',
        ],
        warning: 'Bilinç kapalı ise ABC hızla değerlendirilmelidir.',
      ),
    ],
  ),

  // 2. HASTA/OLAY YERİ DEĞERLENDİRMESİ
  Topic(
    id: 'degerlendirme-01',
    category: 'Temel Bilgiler',
    title: 'Hasta / Olay Yerinin Değerlendirilmesi',
    summary: 'Vücut sistemleri, yaşam bulguları ve hasta değerlendirme aşamaları.',
    risk: 'Bilgi',
    minutes: 12,
    icon: Icons.assistant,
    color: infoBlue,
    riskLevel: 'Temel Bilgi',
    subtitle: 'Doğru değerlendirme doğru müdahaleyi getirir',
    contentBlocks: const [
      WikiContentBlock(
        title: 'Vücut Sistemleri',
        bulletPoints: [
          'Hareket Sistemi: Kemikler, eklemler, kaslar',
          'Dolaşım Sistemi: Kalp, kan damarları, kan',
          'Sinir Sistemi: Beyin, beyincik, omurilik',
          'Solunum Sistemi: Solunum yolları, akciğerler',
          'Boşaltım Sistemi: Böbrekler, idrar yolları',
          'Sindirim Sistemi: Ağız, mide, bağırsaklar',
        ],
      ),
      WikiContentBlock(
        title: 'Yaşam Bulguları',
        bulletPoints: [
          'Bilinç: Uyaranlara verilen tepki',
          'Solunum: Yetişkinde 12-20/dk, çocukta 16-22/dk, bebekte 18-24/dk',
          'Nabız: Yetişkinde 60-100/dk, çocukta 100-120/dk, bebekte 100-140/dk',
          'Vücut Isısı: Normal 36.5°C, koltuk altından ölçülür',
          'Kan Basıncı: Normal 100/140 - 50/100 mm Hg',
        ],
      ),
      WikiContentBlock(
        title: 'İlk Değerlendirme Aşamaları (ABC)',
        bulletPoints: [
          'A. Hava Yolu Açıklığı: Baş-çene pozisyonu, yabancı cisim kontrolü',
          'B. Solunum: Bak-Dinle-Hisset yöntemi ile 10 saniye',
          'C. Dolaşım: Şah damarından 5 saniye nabız kontrolü',
        ],
        tip: 'Bilinç kapalı, solunum ve nabız varsa hemen kurtarma pozisyonuna getirilir.',
      ),
      WikiContentBlock(
        title: 'İkinci Değerlendirme',
        bulletPoints: [
          'Görüşerek bilgi edinme',
          'Baştan aşağı kontrol: Baş, boyun, göğüs, karın, kol ve bacaklar',
          'Kırık, yara, kanama, şekil bozukluğu araştırılır',
        ],
      ),
    ],
  ),

  // 3. TEMEL YAŞAM DESTEĞİ VE ŞOK CİHAZI
  Topic(
    id: 'tyd-01',
    category: 'Acil Müdahale',
    title: 'Temel Yaşam Desteği ve Şok Cihazı',
    summary: 'Yetişkin, çocuk ve bebeklerde kalp masajı ile yapay solunum uygulamaları.',
    risk: 'Yüksek',
    minutes: 15,
    icon: Icons.favorite,
    color: emergencyRed,
    riskLevel: 'Acil Müdahale',
    subtitle: 'Kalp durmasında ilk 4 dakika çok kritik!',
    contentBlocks: const [
      WikiContentBlock(
        title: 'Yetişkinlerde TYD (30:2)',
        bulletPoints: [
          'Bilinci kontrol et, 112\'yi ara veya arat',
          'Sert zemine sırtüstü yatır',
          'Göğüs kemiğinin alt yarısına ellerini yerleştir',
          'Göğüs 5-6 cm inecek şekilde bastır (dakikada 100-120 kez)',
          '30 göğüs basısından sonra 2 suni solunum yap',
          '112 veya OED gelene kadar devam et',
        ],
        tip: 'Stayin\' Alive şarkısı tempo için iyi bir referanstır.',
      ),
      WikiContentBlock(
        title: 'Çocuklarda (1-8 yaş) TYD',
        bulletPoints: [
          'Tek el veya iki elle göğüs basısı',
          'Göğüs 5 cm inecek şekilde bastır',
          '30 göğüs basısı, 2 suni solunum (30:2)',
          'Tek kişiysen 5 tur TYD sonra 112\'yi ara',
        ],
      ),
      WikiContentBlock(
        title: 'Bebeklerde (0-1 yaş) TYD',
        bulletPoints: [
          '2 parmakla veya 2 başparmakla göğüs basısı',
          'Göğüs 4 cm inecek şekilde bastır',
          '30 göğüs basısı, 2 suni solunum (ağız-burun birlikte)',
          'Tek kişiysen 5 tur TYD sonra 112\'yi ara',
        ],
      ),
      WikiContentBlock(
        title: 'OED (Otomatik Eksternal Defibrilatör)',
        bulletPoints: [
          'Cihazı aç, sesli talimatları dinle',
          'Pedları resimde gösterilen yerlere yapıştır',
          'Analiz sırasında hastaya dokunma',
          'Şok önerilirse, "şok verilecek" uyarısından sonra düğmeye bas',
          'Şoktan hemen sonra TYD\'ye devam et',
        ],
        warning: 'OED 1 yaş üstü çocuk ve yetişkinlerde kullanılır. Bebeklerde özel pedlar gerekir.',
      ),
    ],
  ),

  // 4. SOLUNUM YOLU TIKANIKLIĞI
  Topic(
    id: 'tikaniklik-01',
    category: 'Acil Müdahale',
    title: 'Solunum Yolu Tıkanıklığı',
    summary: 'Kısmi ve tam tıkanıklık durumlarında Heimlich manevrası uygulaması.',
    risk: 'Yüksek',
    minutes: 12,
    icon: Icons.warning,
    color: emergencyRed,
    riskLevel: 'Acil Müdahale',
    subtitle: 'Tam tıkanıklık hemen müdahale gerektirir!',
    contentBlocks: const [
      WikiContentBlock(
        title: 'Kısmi Tıkanıklık',
        bulletPoints: [
          'Hasta öksürebilir, nefes alabilir, konuşabilir',
          'Öksürmeye teşvik edilir, dokunulmaz',
          'Yakından izlenir, başka girişimde bulunulmaz',
        ],
        tip: 'Öksürük etkili bir savunma mekanizmasıdır, engellemeyin.',
      ),
      WikiContentBlock(
        title: 'Tam Tıkanıklık - Heimlich Manevrası',
        bulletPoints: [
          'Hasta nefes alamaz, konuşamaz, ellerini boynuna götürür, rengi morarır',
          '5 kez sırtına (kürek kemikleri arasına) vurulur',
          'Arkasına geçilir, bir el yumruk yapılıp göbek ile göğüs kemiği arasına yerleştirilir',
          'Diğer elle kavranır, içe ve yukarı doğru 5 kez baskı uygulanır',
          '5 sırt vuruşu - 5 karın baskısı döngüsü devam eder',
        ],
      ),
      WikiContentBlock(
        title: 'Bebeklerde Tam Tıkanıklık',
        bulletPoints: [
          'Yüzüstü kol üzerine yatırılır, baş aşağıda tutulur',
          '5 kez sırtına (kürek kemikleri arasına) vurulur',
          'Sırtüstü çevrilir, 2 parmakla 5 göğüs basısı yapılır',
          '5 sırt vuruşu - 5 göğüs basısı devam eder',
          '112 çağrılır',
        ],
      ),
      WikiContentBlock(
        title: 'Bilinç Kaybı Durumunda',
        bulletPoints: [
          'Hasta yere yatırılır',
          '112 çağrılır',
          'TYD\'ye başlanır (30 göğüs basısı, 2 suni solunum)',
          'Her solunumda ağız içi kontrol edilir',
        ],
      ),
    ],
  ),

  // 5. KANAMALAR
  Topic(
    id: 'kanama-01',
    category: 'Acil Müdahale',
    title: 'Kanamalar',
    summary: 'Dış, iç ve doğal deliklerden olan kanamalarda ilk yardım ve turnike uygulaması.',
    risk: 'Yüksek',
    minutes: 14,
    icon: Icons.bloodtype,
    color: emergencyRed,
    riskLevel: 'Acil Müdahale',
    subtitle: 'Şiddetli kanama dakikalar içinde ölümcül olabilir!',
    contentBlocks: const [
      WikiContentBlock(
        title: 'Dış Kanamalarda İlk Yardım',
        bulletPoints: [
          'Kanayan yer üzerine temiz bezle direkt basınç uygula',
          'Kanama durmazsa ikinci bir bez ekle',
          'Kanayan bölgeyi kalp seviyesinden yukarı kaldır',
          'Baskı noktalarına baskı uygula (kol, bacak, kasık)',
          'Turnike sadece son çare olarak uygulanır',
        ],
      ),
      WikiContentBlock(
        title: 'İç Kanamalarda İlk Yardım',
        bulletPoints: [
          'Şok belirtilerini kontrol et (soğuk terleme, hızlı nabız, huzursuzluk)',
          'Hastayı sırtüstü yatır, ayakları 30 cm yukarı kaldır',
          'Üzerini ört, sıcak tut',
          'Asla yiyecek-içecek verme',
          '112\'yi ara, hızlıca hastaneye ulaştır',
        ],
        warning: 'İç kanama dışarıdan görülmez ama çok tehlikelidir!',
      ),
      WikiContentBlock(
        title: 'Turnike Uygulama (Son Çare)',
        bulletPoints: [
          'Sadece çok sayıda yaralı, uzuv kopması veya baskıyla durmayan kanamalarda',
          '8-10 cm genişliğinde malzeme kullan (kravat, bandaj)',
          'Kopan uzva en yakın sağlam bölgeye uygula',
          'Kanama duruncaya kadar sık, daha fazla sıkma',
          'Uygulama saatini yazıp hastanın üzerine iğnele',
          '15-20 dakikada bir 5-10 saniye gevşet',
        ],
      ),
      WikiContentBlock(
        title: 'Doğal Deliklerden Kanamalar',
        bulletPoints: [
          'Burun: Oturt, baş hafif öne, burun kanatlarını 10-15 dk sık',
          'Kulak: Temiz bezle kapat, kanayan kulak üstüne yan yatır',
          'Ağız: Diş eti/çürükse temiz gazlı bezle baskı',
          'Göz yabancı cisim/kanama: Bardağa benzer koruyucu yap, hastaneye git',
        ],
      ),
    ],
  ),

  // 6. YARALANMALAR
  Topic(
    id: 'yaralanma-01',
    category: 'Yaralanmalar',
    title: 'Yaralanmalar',
    summary: 'Kesik, delici, ezikli yaralar ve kafa-omurga yaralanmalarında ilk yardım.',
    risk: 'Orta',
    minutes: 12,
    icon: Icons.healing,
    color: warningOrange,
    riskLevel: 'Dikkatli Müdahale',
    subtitle: 'Yaradaki yabancı cisimleri çıkarmaya çalışma!',
    contentBlocks: const [
      WikiContentBlock(
        title: 'Genel Yaralanmalarda İlk Yardım',
        bulletPoints: [
          'Yaşam bulgularını değerlendir (ABC)',
          'Kanamayı durdur',
          'Yaranın üzerini temiz bezle kapat',
          'Sağlık kuruluşuna gitmesini sağla',
          'Tetanos aşısı konusunda uyar',
        ],
        warning: 'Yaradaki yabancı cisimlere dokunma!',
      ),
      WikiContentBlock(
        title: 'Delici Göğüs Yaralanmaları',
        bulletPoints: [
          'Plastik poşet veya naylonla kapatılmış bezle yarayı kapat',
          'Bir ucu açık bırak (nefes verirken hava çıksın)',
          'Hasta bilinçliyse yarı oturur pozisyona getir',
          'Ağızdan hiçbir şey verme',
          '112\'yi ara',
        ],
        tip: 'Yaraya hava girişini engellemek hayati önem taşır.',
      ),
      WikiContentBlock(
        title: 'Delici Karın Yaralanmaları',
        bulletPoints: [
          'Dışarı çıkan organları içeri sokmaya çalışma',
          'Nemli, temiz bezle ört',
          'Bacakları bükülü şekilde sırtüstü yatır',
          'Ağızdan yiyecek-içecek verme',
          '112\'yi ara',
        ],
      ),
      WikiContentBlock(
        title: 'Kafatası ve Omurga Yaralanmaları',
        bulletPoints: [
          'Hareket ettirme, boyunluk tak',
          'Baş-boyun-gövde eksenini koru',
          'Bilinç değişikliği, kulak-burundan kan/sıvı gelmesi, felç belirtilerini kontrol et',
          '112\'yi ara, sarsmadan taşı',
        ],
        warning: 'Trafik kazalarında ölümlerin %80\'i kafa ve omurga yaralanmalarından kaynaklanır.',
      ),
    ],
  ),

  // 7. YANIK, SICAK ÇARPMASI VE DONMA
  Topic(
    id: 'yanik-01',
    category: 'Çevresel',
    title: 'Yanık, Sıcak Çarpması ve Donma',
    summary: 'Yanık dereceleri, kimyasal/elektrik yanıkları, sıcak çarpması ve donmada ilk yardım.',
    risk: 'Orta',
    minutes: 15,
    icon: Icons.whatshot,
    color: warningOrange,
    riskLevel: 'Acil Müdahale',
    subtitle: 'Yanıkta ilk 20 dakika soğuk su çok önemli!',
    contentBlocks: const [
      WikiContentBlock(
        title: 'Yanık Dereceleri',
        bulletPoints: [
          '1. Derece: Kızarıklık, ağrı (güneş yanığı)',
          '2. Derece: İçi su dolu kabarcıklar, şiddetli ağrı',
          '3. Derece: Tüm deri tabakaları etkilenmiş, ağrı yok (sinirler harap)',
        ],
        tip: 'Yanık yüzeyi büyükse (avuç içinden büyük) mutlaka hastaneye götür.',
      ),
      WikiContentBlock(
        title: 'Isı Yanıklarında İlk Yardım',
        bulletPoints: [
          'Yanık bölgeyi 20 dakika soğuk suda tut (yanık yüzeyi büyük değilse)',
          'Yanık giysileri keserek çıkar, soyma',
          'Su toplamış yerleri patlatma',
          'Yanık üzerine diş macunu, yoğurt, salça sürme',
          'Temiz bezle ört, hastaneye götür',
        ],
      ),
      WikiContentBlock(
        title: 'Kimyasal Yanıklarda İlk Yardım',
        bulletPoints: [
          'Bol suyla en az 15-20 dakika yıka',
          'Giysileri çıkar',
          '112\'yi ara',
        ],
        warning: 'Kimyasal yanıklarda su temasını hemen kesmek gerekir.',
      ),
      WikiContentBlock(
        title: 'Sıcak Çarpması',
        bulletPoints: [
          'Serin yere al, giysileri çıkar',
          'Soğuk uygula (koltuk altı, kasık)',
          'Bilinç açıksa su içir',
          '112\'yi ara',
        ],
      ),
      WikiContentBlock(
        title: 'Donma',
        bulletPoints: [
          'Ilık ortama al, ıslak giysileri çıkar',
          'Donmuş bölgeyi ovma, kendi kendine ısınmasını bekle',
          'Ilık içecekler ver',
          'Su toplamış bölgeleri patlatma',
          '112\'yi ara',
        ],
      ),
    ],
  ),

  // 8. KIRIK, ÇIKIK VE BURKULMALAR
  Topic(
    id: 'kirik-01',
    category: 'Yaralanmalar',
    title: 'Kırık, Çıkık ve Burkulmalar',
    summary: 'Kırık tespiti, çıkık ve burkulmada ilk yardım uygulamaları.',
    risk: 'Orta',
    minutes: 13,
    icon: Icons.personal_injury,
    color: warningOrange,
    riskLevel: 'Dikkatli Müdahale',
    subtitle: 'Kırık şüphesinde hareket ettirme!',
    contentBlocks: const [
      WikiContentBlock(
        title: 'Kırık Belirtileri',
        bulletPoints: [
          'Hareketle artan ağrı',
          'Şekil bozukluğu',
          'Hareket kaybı',
          'Ödem ve morarma',
          'Kırık sesi (bazen)',
        ],
      ),
      WikiContentBlock(
        title: 'Kırıklarda İlk Yardım',
        bulletPoints: [
          'Hareket ettirme',
          'Açık kırıkta yarayı temiz bezle kapat',
          'Kırık bölgeyi alt ve üst eklemleri de içine alacak şekilde tespit et',
          'Kol kırığında yüzük, saat gibi eşyaları çıkar',
          '112\'yi ara',
        ],
      ),
      WikiContentBlock(
        title: 'Çıkıkta İlk Yardım',
        bulletPoints: [
          'Eklem bulunduğu şekilde tespit et',
          'Çıkığı yerine oturtmaya çalışma',
          'Ağızdan hiçbir şey verme',
          '112\'yi ara',
        ],
      ),
      WikiContentBlock(
        title: 'Burkulmada İlk Yardım',
        bulletPoints: [
          'Sıkıştırıcı bandajla tespit et',
          'Bölgeyi yukarı kaldır',
          'Soğuk uygula',
          'Hareket ettirme',
          '112\'yi ara',
        ],
      ),
      WikiContentBlock(
        title: 'Tespit Kuralları',
        bulletPoints: [
          'Kırık, çıkık, burkulma nasıl bulunduysa öyle tespit et',
          'Alt ve üst eklemleri de içine al',
          'Yumuşak malzemeyle destekle',
          'Parmaklar görünecek şekilde bırak (kan dolaşımı kontrolü için)',
        ],
      ),
    ],
  ),

  // 9. BİLİNÇ BOZUKLUKLARI
  Topic(
    id: 'bilinc-01',
    category: 'Acil Müdahale',
    title: 'Bilinç Bozuklukları',
    summary: 'Bayılma, koma, şok ve havale/sara nöbetlerinde ilk yardım.',
    risk: 'Yüksek',
    minutes: 15,
    icon: Icons.sick,
    color: emergencyRed,
    riskLevel: 'Acil Müdahale',
    subtitle: 'Nedenini bilmeden hastayı ayağa kaldırma!',
    contentBlocks: const [
      WikiContentBlock(
        title: 'Bayılma (Senkop)',
        bulletPoints: [
          'Sırtüstü yatır, ayakları 30 cm yükselt',
          'Sıkı giysileri gevşet, temiz hava sağla',
          '10 dakikada kendine gelmezse 112\'yi ara',
          'Bayılan kişiye su veya ilaç verme',
        ],
        tip: 'Bayılma öncesi baş dönmesi, bulanık görme, terleme olabilir.',
      ),
      WikiContentBlock(
        title: 'Koma',
        bulletPoints: [
          '112\'yi hemen ara',
          'ABC kontrolü yap',
          'Yan yatış pozisyonu ver',
          'Göz bebeklerini kontrol et (farklı büyüklükteyse beyin hasarı işareti)',
          'Üstünü ört, vücut ısısını koru',
        ],
      ),
      WikiContentBlock(
        title: 'Şok',
        bulletPoints: [
          'Yatır, ayakları kalp seviyesinden yukarı kaldır',
          'Kanama varsa hemen durdur',
          'Üstünü battaniye ile ört (aşırı sıcak değil)',
          'Su veya ağızdan hiçbir şey verme',
          '112\'yi ara',
        ],
        warning: 'Şokta hasta susuzluk hisseder ama su içmesine izin verme!',
      ),
      WikiContentBlock(
        title: 'Sara (Epilepsi) Nöbeti',
        bulletPoints: [
          'Etraftaki kesici/sert eşyaları uzaklaştır',
          'Başının altına yumuşak bir şey koy',
          'Yan yatır, tükürüğünün akmasını sağla',
          'Ağzına hiçbir şey sokma, çeneyi açmaya çalışma',
          'Nöbet süresini ve hareketleri not al',
        ],
      ),
      WikiContentBlock(
        title: 'Kan Şekeri Düşüklüğü',
        bulletPoints: [
          'Bilinç açıksa şeker veya şekerli içecek ver',
          '15-20 dakikada düzelmezse 112\'yi ara',
          'Bilinç kapalıysa kurtarma pozisyonu ver, 112\'yi ara',
        ],
        tip: 'Aşırı şeker verilmesi, düşük kan şekerinden daha az zararlıdır.',
      ),
    ],
  ),

  // 10. ZEHİRLENMELER
  Topic(
    id: 'zehir-01',
    category: 'Acil Müdahale',
    title: 'Zehirlenmeler',
    summary: 'Sindirim, solunum ve cilt yoluyla zehirlenmelerde ilk yardım.',
    risk: 'Yüksek',
    minutes: 14,
    icon: Icons.dangerous,
    color: emergencyRed,
    riskLevel: 'Acil Müdahale',
    subtitle: 'Zehir Danışma Merkezi: 114',
    contentBlocks: const [
      WikiContentBlock(
        title: 'Sindirim Yolu Zehirlenmeleri',
        bulletPoints: [
          'Bilinç kontrolü yap',
          'Ağız zehirli maddeyle temas etmişse su ile çalkala',
          'Asla kusturmaya çalışma (özellikle yakıcı maddelerde)',
          'Zehirli madde örneğini sakla',
          '112 veya 114\'ü ara',
        ],
        warning: 'Yakıcı maddelerde (asit, alkali) kesinlikle kusturulmaz!',
      ),
      WikiContentBlock(
        title: 'Solunum Yolu Zehirlenmeleri',
        bulletPoints: [
          'Hastayı temiz havaya çıkar',
          'Ortamı havalandır',
          'ABC kontrolü yap',
          'Kendini koru (maske, ıslak bez)',
          '112\'yi ara',
        ],
      ),
      WikiContentBlock(
        title: 'Cilt Yolu Zehirlenmeleri',
        bulletPoints: [
          'Ellerin zehirle temasını önle',
          'Zehir bulaşmış giysileri çıkar',
          'Cildi bol suyla 15-20 dakika yıka',
          '112\'yi ara',
        ],
      ),
      WikiContentBlock(
        title: 'Karbonmonoksit Zehirlenmesi',
        bulletPoints: [
          'Hastayı temiz havaya çıkar',
          'ABC kontrolü yap',
          '112\'yi ara',
          'Ortamı havalandır',
        ],
        tip: 'Karbonmonoksit renksiz, kokusuz bir gazdır. Şofben, soba, egzoz kaynaklı olabilir.',
      ),
    ],
  ),

  // 11. HAYVAN ISIRMALARI
  Topic(
    id: 'hayvan-01',
    category: 'Acil Müdahale',
    title: 'Hayvan Isırmaları',
    summary: 'Köpek/kedi ısırığı, yılan/akrep sokması ve arı sokmalarında ilk yardım.',
    risk: 'Yüksek',
    minutes: 12,
    icon: Icons.pets,
    color: emergencyRed,
    riskLevel: 'Acil Müdahale',
    subtitle: 'Kuduz ölümcüldür, her ısırıkta hastaneye başvur!',
    contentBlocks: const [
      WikiContentBlock(
        title: 'Köpek/Kedi Isırığı (Kuduz Riski)',
        bulletPoints: [
          'Yarayı bol sabunlu suyla 10-15 dakika yıka',
          'Temiz bezle kapat',
          'Mutlaka hastaneye git (tetanoz+kuduz aşısı)',
          'Hayvanı gözlem altına aldırmaya çalış',
          '112\'yi ara (şiddetli kanama/şok varsa)',
        ],
        warning: 'Kuduz ölümcüldür, 24 saat içinde aşı başlatılmalı!',
      ),
      WikiContentBlock(
        title: 'Yılan Sokması',
        bulletPoints: [
          'Sakin ol, hareketi azalt',
          'Yarayı sabunlu suyla temizle',
          'Bölgeyi kalp seviyesinden aşağıda tut',
          'Sıkı bandaj/turnike yapma, emme işlemi yapma',
          '112\'yi ara, yılanı tanımlamaya çalış',
        ],
      ),
      WikiContentBlock(
        title: 'Akrep Sokması',
        bulletPoints: [
          'Bölgeyi sabunlu suyla yıka',
          'Soğuk uygula',
          'Alerji belirtilerini izle',
          'Şiddetli ağrı/alerji varsa hastaneye git',
        ],
      ),
      WikiContentBlock(
        title: 'Arı Sokması',
        bulletPoints: [
          'İğneyi cımbızla çıkar (sıkma)',
          'Soğuk uygula',
          'Alerji belirtilerini izle (nefes darlığı, dil şişmesi)',
          'Nefes darlığı varsa 112\'yi ara',
        ],
        tip: 'Alerjisi olan kişilerin epinefrin oto-enjektörü (EpiPen) varsa hemen uygula.',
      ),
    ],
  ),

  // 12. YABANCI CİSİM KAÇMASI
  Topic(
    id: 'yabanci-01',
    category: 'Dikkatli Müdahale',
    title: 'Yabancı Cisim Kaçması',
    summary: 'Göz, kulak, burun ve deriye yabancı cisim kaçmasında ilk yardım.',
    risk: 'Orta',
    minutes: 8,
    icon: Icons.remove_red_eye,
    color: warningOrange,
    riskLevel: 'Dikkatli Müdahale',
    subtitle: 'Zorlamak daha derine itebilir!',
    contentBlocks: const [
      WikiContentBlock(
        title: 'Göze Yabancı Cisim',
        bulletPoints: [
          'Gözü ovuşturmamasını söyle',
          'Göz kapağını altına ve üstüne bak',
          'Görünür cisim varsa temiz bez ucuyla al',
          'Çıkmıyorsa gözü kapat, bezle kapat, doktora git',
        ],
        warning: 'Gözü ovuşturma, cımbız kullanma!',
      ),
      WikiContentBlock(
        title: 'Kulağa Cisim Kaçması',
        bulletPoints: [
          'Cismi görebiliyorsan cımbızla çıkar',
          'Göremiyorsan kulak memesini aşağı-arkaya çek',
          'Kulak damlası/su kullanma (şişebilir)',
          'Çıkmıyorsa KBB doktoruna git',
        ],
      ),
      WikiContentBlock(
        title: 'Buruna Cisim Kaçması',
        bulletPoints: [
          'Ağızdan nefes almasını sağla',
          'Diğer burun deliğini kapatıp sümkürt',
          'Çıkmıyorsa doktora git (zorlama derine iter)',
        ],
        tip: 'Özellikle çocuklarda bezelye, boncuk, pil dikkat!',
      ),
      WikiContentBlock(
        title: 'Deriye Batık Cisimler',
        bulletPoints: [
          'Küçükse steril iğneyle çıkar',
          'Büyük/derse doktora git',
          'Temizle, antiseptik uygula',
          'Tetanoz aşısı kontrolü yap',
        ],
      ),
    ],
  ),

  // 13. BOĞULMALAR
  Topic(
    id: 'bogulma-01',
    category: 'Acil Müdahale',
    title: 'Boğulmalar',
    summary: 'Suda boğulma ve havayolu tıkanıklığına bağlı boğulmalarda ilk yardım.',
    risk: 'Yüksek',
    minutes: 10,
    icon: Icons.waves,
    color: emergencyRed,
    riskLevel: 'Acil Müdahale',
    subtitle: 'Soğuk suda boğulma şansı daha yüksektir!',
    contentBlocks: const [
      WikiContentBlock(
        title: 'Suda Boğulma',
        bulletPoints: [
          'Güvenliği sağla (kendini riske atma)',
          'Sudan çıkar, ıslak giysileri çıkar',
          'ABC kontrolü yap',
          'Solunum yoksa TYD\'ye başla',
          '112\'yi ara, battaniye ile ısıt',
        ],
        warning: 'Soğuk suda 30 dakikaya kadar kurtulma şansı var!',
      ),
      WikiContentBlock(
        title: 'Tam Tıkanma (Heimlich)',
        bulletPoints: [
          'Heimlich manevrası yap',
          'Bebekse sırtına vur + göğüs basısı',
          'Bilincini kaybederse TYD\'ye başla',
          '112\'yi ara',
        ],
      ),
      WikiContentBlock(
        title: 'Kısmi Tıkanma',
        bulletPoints: [
          'Öksürmeye teşvik et',
          'Sırtına vurma',
          'Bol sıvı verme',
          'Geçmezse hastaneye git',
        ],
      ),
      WikiContentBlock(
        title: 'Kimyasal/Gaz ile Boğulma',
        bulletPoints: [
          'Hemen temiz havaya çıkar',
          'ABC kontrolü yap',
          '112\'yi ara',
          'Kendini koru (maske)',
        ],
      ),
    ],
  ),

  // 14. TAŞIMA TEKNİKLERİ
  Topic(
    id: 'tasima-01',
    category: 'Önemli Bilgi',
    title: 'Taşıma Teknikleri',
    summary: 'Hasta/yaralıyı doğru pozisyonda ve güvenli şekilde taşıma yöntemleri.',
    risk: 'Orta',
    minutes: 12,
    icon: Icons.transfer_within_a_station,
    color: warningOrange,
    riskLevel: 'Önemli Bilgi',
    subtitle: 'Yanlış taşıma kalıcı sakatlık yapar!',
    contentBlocks: const [
      WikiContentBlock(
        title: 'Genel Kurallar',
        bulletPoints: [
          'Hayati tehlike yoksa hareket ettirme',
          'Omurga yaralanması şüphesinde asla hareket ettirme',
          '112 gelene kadar yerinde stabil tut',
          'Sadece yangın, patlama tehlikesi varsa taşı',
        ],
        warning: 'Omurga yaralanmasında yanlış taşıma felç yapar!',
      ),
      WikiContentBlock(
        title: 'Sürükleme Teknikleri',
        bulletPoints: [
          'Battaniye/çarşaf ile sürükle',
          'Ayak bileklerinden tutarak sürükle',
          'Koltuk altından tutarak sürükle',
          'Sadece kısa mesafe için kullan',
        ],
      ),
      WikiContentBlock(
        title: 'İki Kişi ile Taşıma',
        bulletPoints: [
          'İki elle oturma taşıması',
          'Altın beşik yöntemi',
          'Sandalyede taşıma',
          'Sedye ile taşıma (battaniye + sopa)',
        ],
      ),
      WikiContentBlock(
        title: 'Acil Çıkış Pozisyonları',
        bulletPoints: [
          'Yan yatış (koma) pozisyonu',
          'Oturur pozisyon (nefes darlığında)',
          'Şok pozisyonu (ayaklar yukarı)',
          'Yarı oturur pozisyon (göğüs yaralanması)',
        ],
      ),
      WikiContentBlock(
        title: 'Kurtarma (Yan Yatış) Pozisyonu',
        bulletPoints: [
          'Bilinç kapalı, solunumu olan tüm hastalar için',
          'Ağızdaki sıvıların akmasını sağlar',
          'Solunum yolunu açar',
          'Aspirasyon riskini azaltır',
        ],
      ),
    ],
  ),
];