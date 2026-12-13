# FaunaNusa 3007

Aplikasi Flutter ensiklopedia fauna khas Indonesia. Tugas proyek akhir mata kuliah Aplikasi Mobile.

## Fitur

- Login, daftar, dan keluar dengan Firebase Authentication (Email/Password).
- Daftar 30 fauna dari REST API (JSON di repo ini, `data/fauna.json`) dalam grid, dengan filter pulau dan tarik untuk muat ulang.
- Halaman detail dengan animasi Hero dan label status konservasi IUCN.
- Simpan fauna ke favorit beserta catatan (SQLite), geser untuk menghapus.
- Tema gelap yang tersimpan (shared_preferences).

## Struktur folder

```
lib/
  models/     Fauna, Favorit
  services/   FaunaService (HTTP), AuthService (Firebase), DatabaseService (SQLite)
  providers/  FaunaProvider, FavoritProvider, SettingsProvider
  pages/      AuthGate, Login, Register, Home, Jelajah, Detail, Favorit, Profil
  widgets/    FaunaCard, StatusBadge, PulauChip, AppLogo
  theme/      warna dan tema terang/gelap
test/         unit test dan widget test
data/         fauna.json (sumber API)
```

## Menjalankan

```
flutter pub get
flutter run
```

Jalankan di emulator atau HP Android (target Windows tidak didukung Firebase).

## Test

```
flutter analyze
flutter test
```

## Build APK rilis

1. Buat keystore sekali saja (simpan di luar folder proyek):
   `keytool -genkey -v -keystore <path>/faunanusa-3007.jks -keyalg RSA -keysize 2048 -validity 10000 -alias faunanusa`
2. Buat `android/key.properties` (tidak di-commit):
   ```
   storePassword=<password keystore>
   keyPassword=<password key>
   keyAlias=faunanusa
   storeFile=<path lengkap ke faunanusa-3007.jks>
   ```
3. `flutter build apk --release` → `build/app/outputs/flutter-apk/app-release.apk`

## Sumber data

Foto satwa dari Wikimedia Commons. Font Poppins (SIL Open Font License).
