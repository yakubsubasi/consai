# AI Konsültan Onboarding

Bu klasör AI Konsültan uygulamasının onboarding akışını içerir.

## Onboarding Akışı

### 1. Hoşgeldin Ekranı (`welcome_page.dart`)
- Gradient arka plan ile hero section
- Uygulama tanıtımı
- "Devam Et" butonu

### 2. Kullanıcı Profili (`user_profile_page.dart`)
- Ünvan seçimi (Radio buttons)
- Mesleki deneyim (Dropdown)
- Çalışma alanları (Multi-select chips)

### 3. Çalışma Ortamı (`work_environment_page.dart`)
- Kurum tipi seçimi (Card selection)
- Birinci, İkinci, Üçüncü Basamak seçenekleri

### 4. Kaynak Erişimi (`resource_access_page.dart`)
- Mevcut tanı yöntemlerinin seçimi
- Kategorize edilmiş checkboxlar
- "Tümünü Seç/Temizle" işlevleri

### 5. Klinik Tercihler (`clinical_preferences_page.dart`)
- Yanıt detay seviyesi (Slider)
- Öneri yaklaşımı (Toggle group)
- Dil tercihleri (Switches)

### 6. Tamamlama (`completion_page.dart`)
- Başarı animasyonu
- Profil özeti kartı
- Ana uygulamaya geçiş

## Kullanım

```dart
import 'package:consai/onboarding/index.dart';

// Onboarding sayfasını göster
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => const OnboardingPage()),
);
```

## Özellikler

- **Responsive Tasarım**: Tüm ekran boyutları için optimize edilmiş
- **Animasyonlar**: Smooth geçişler ve micro-interactions
- **Durum Yönetimi**: SharedPreferences ile onboarding durumu takibi
- **Türkçe UI**: Tam Türkçe arayüz
- **Progress Indicator**: Kullanıcı için ilerleme göstergesi
- **Validation**: Form validasyonları ve gereksinimleri
