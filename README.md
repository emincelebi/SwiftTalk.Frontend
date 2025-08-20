# SwiftTalk Frontend

Bu repo **SwiftTalk** isimli bir mesajlaşma uygulamasının Flutter frontend kısmıdır.  
Proje halen geliştirilme aşamasındadır 🚧

---

## 📌 Durum
- [x] Flutter projesi ayağa kaldırıldı
- [x] Auth / Conversation / Message için temel dosya yapısı kuruldu
- [ ] UI tasarımları tamamlanacak
- [ ] State management (Bloc) detayları netleştirilecek
- [ ] Backend entegrasyonu ilerletilecek
- [ ] Testler eklenecek

---

## 🛠️ Kurulum

### 1. Repo'yu klonla
```bash
git clone https://github.com/kullaniciadi/SwiftTalk.git
cd SwiftTalk/SwiftTalk.Frontend
```

### 2. Paketleri yükle
```bash
flutter pub get
```

### 3. Ortam değişkenlerini ayarla
`.env` dosyası oluştur ve içine backend URL gibi değişkenleri yaz:  

```env
API_URL='senin_apin'
```

> `.env` dosyası `.gitignore` içinde, bu yüzden örnek için `.env.example` kullanabilirsin.

### 4. Çalıştır
```bash
flutter run
```

---

## 🔑 Geliştirici Notları
- `flutter_dotenv` kullanılıyor, `.env` dosyası **projenin kök dizininde (SwiftTalk.Frontend/.env)** olmalı.
- Backend entegrasyonu için `SwiftTalk.Backend` dizinine bak.
- Henüz production build için optimizasyon yapılmadı.
- UI henüz prototip seviyesinde.

---

## 📂 Klasör Yapısı (özet)
```
lib/
 ├── core/                # Ortak servisler (örn: Socket, Theme)
 ├── features/            # Feature bazlı yapı
 │   ├── auth/            # Authentication
 │   ├── conversation/    # Konuşmalar
 │   └── messages/        # Mesajlar
 └── main.dart            # Uygulama girişi
```

---

## 📅 Yol Haritası
- [ ] UI/UX revizyon
- [ ] Error handling & logging
- [ ] Unit & widget testleri
- [ ] Push notification desteği
- [ ] Deployment ayarları

---

## 🤝 Katkı
Proje daha erken aşamada. Pull request veya issue açabilirsin.  

---

## 📜 Lisans
Henüz belirlenmedi.
