\
# İlk Yardım V2 (Flutter)

Bu proje, **MEB içerik yapısını referans alarak** kullanıcı dostu, kurumsal ve premium bir mobil ilk yardım rehberi taslağıdır.

## Klasör
Bu projeyi Windows'ta örneğin şu dizine koyup çalıştırabilirsiniz:
`E:\projeler\ilkyardımv2`

> Not: Flutter proje klasör adında Türkçe karakter sorun çıkarabilir. Öneri:
> `E:\projeler\ilkyardimv2`

## Kurulum
1) Flutter SDK kurulu olmalı: https://docs.flutter.dev/get-started/install  
2) Proje dizininde:
```bash
flutter pub get
flutter run
```

## Özellikler (MVP)
- Alt menü (Ana Sayfa / Konular / Acil Durum / Profil)
- Konu listesi ve örnek konu detay sayfası (adım adım)
- Favoriler (local, SharedPreferences)
- Son görüntülenenler (local, SharedPreferences)
- 112 arama (url_launcher)
- Kurumsal/premium tema (Material 3, kontrollü kırmızı vurgu)

## İçerik
Örnek veri `assets/data` yerine `lib/src/data/sample_topics.dart` içinde tutuluyor.
Sonraki adımda bunu JSON'a taşıyıp içerik yönetimini kolaylaştırabiliriz.

## Yapılacaklar (sonraki iterasyon)
- MEB başlıklarının tamamını data set'e geçirmek
- Konu bazlı kısa test/quiz
- Offline full-text arama
- Görsel/animasyon modülü
- Acil durum "rehber" akışı ve konum modülü
